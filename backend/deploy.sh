#!/bin/bash
# Creates (or updates) the PrivacyCard feedback backend in AWS:
#   DynamoDB table  -> stores searches and card reports
#   IAM role        -> lets the Lambda write logs and add items to that one table, nothing else
#   Lambda + URL    -> public HTTPS endpoint the iPhone app POSTs to
# Run from this folder in AWS CloudShell or anywhere with the AWS CLI: ./deploy.sh
set -euo pipefail
cd "$(dirname "$0")"

REGION=eu-west-1
TABLE=privacycard-events
ROLE=privacycard-feedback-lambda
FN=privacycard-feedback
export AWS_DEFAULT_REGION=$REGION
ACCOUNT=$(aws sts get-caller-identity --query Account --output text)
TABLE_ARN=arn:aws:dynamodb:$REGION:$ACCOUNT:table/$TABLE
echo "Account $ACCOUNT, region $REGION"

if ! aws dynamodb describe-table --table-name $TABLE >/dev/null 2>&1; then
  aws dynamodb create-table --table-name $TABLE --billing-mode PAY_PER_REQUEST \
    --attribute-definitions AttributeName=pk,AttributeType=S AttributeName=sk,AttributeType=S \
    --key-schema AttributeName=pk,KeyType=HASH AttributeName=sk,KeyType=RANGE >/dev/null
  aws dynamodb wait table-exists --table-name $TABLE
fi
echo "Table $TABLE ready"

if ! aws iam get-role --role-name $ROLE >/dev/null 2>&1; then
  aws iam create-role --role-name $ROLE --assume-role-policy-document \
    '{"Version":"2012-10-17","Statement":[{"Effect":"Allow","Principal":{"Service":"lambda.amazonaws.com"},"Action":"sts:AssumeRole"}]}' >/dev/null
  aws iam attach-role-policy --role-name $ROLE \
    --policy-arn arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole
  sleep 10 # let the new role propagate before Lambda uses it
fi
aws iam put-role-policy --role-name $ROLE --policy-name put-events --policy-document \
  "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Action\":\"dynamodb:PutItem\",\"Resource\":\"$TABLE_ARN\"}]}"
ROLE_ARN=$(aws iam get-role --role-name $ROLE --query Role.Arn --output text)
echo "Role $ROLE ready"

rm -f /tmp/privacycard-fn.zip && zip -q -j /tmp/privacycard-fn.zip lambda_function.py
if aws lambda get-function --function-name $FN >/dev/null 2>&1; then
  aws lambda update-function-code --function-name $FN --zip-file fileb:///tmp/privacycard-fn.zip >/dev/null
  aws lambda wait function-updated-v2 --function-name $FN
else
  aws lambda create-function --function-name $FN --runtime python3.13 --architectures arm64 \
    --handler lambda_function.lambda_handler --role "$ROLE_ARN" --timeout 5 --memory-size 128 \
    --environment "Variables={TABLE_NAME=$TABLE}" --zip-file fileb:///tmp/privacycard-fn.zip >/dev/null
  aws lambda wait function-active-v2 --function-name $FN
fi
echo "Function $FN ready"

if ! aws lambda get-function-url-config --function-name $FN >/dev/null 2>&1; then
  aws lambda create-function-url-config --function-name $FN --auth-type NONE >/dev/null
  aws lambda add-permission --function-name $FN --statement-id public-url \
    --action lambda:InvokeFunctionUrl --principal '*' --function-url-auth-type NONE >/dev/null
  aws lambda add-permission --function-name $FN --statement-id public-url-invoke \
    --action lambda:InvokeFunction --principal '*' --invoked-via-function-url >/dev/null \
    || echo "(skipped InvokeFunction permission: this CLI version does not need or support it)"
fi

# Cap concurrent runs so junk traffic can't run up a bill. New accounts may not allow reserving.
aws lambda put-function-concurrency --function-name $FN --reserved-concurrent-executions 5 >/dev/null \
  || echo "(could not reserve concurrency on this account; skipped)"
aws logs create-log-group --log-group-name /aws/lambda/$FN 2>/dev/null || true
aws logs put-retention-policy --log-group-name /aws/lambda/$FN --retention-in-days 14

URL=$(aws lambda get-function-url-config --function-name $FN --query FunctionUrl --output text)
echo "PCFeedbackURL=$URL"
