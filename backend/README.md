# PrivacyCard feedback backend

Receives anonymous searches and "worked / didn't work" card reports from the iPhone app
and stores them in DynamoDB.

| Resource | Name | Region |
|---|---|---|
| Lambda (Python 3.13, arm64, max 5 concurrent) | `privacycard-feedback` | eu-west-1 |
| Function URL (public, POST only) | printed by `deploy.sh`; not committed | |
| DynamoDB table (on-demand) | `privacycard-events` | eu-west-1 |
| IAM role (logs + `PutItem` on that table only) | `privacycard-feedback-lambda` | |

The app reads the URL from `PC_FEEDBACK_URL` in `ios/Secrets.xcconfig`, which is git-ignored so
the endpoint isn't published in this public repo (see
[`../ios/Secrets.example.xcconfig`](../ios/Secrets.example.xcconfig)).

## Data
Partition key `pk` is the event type, sort key `sk` is `<ISO time>#<uuid>`.

- `search`: `query` (whitespace-collapsed, max 100 chars)
- `report`: `storeId`, `worked` (bool)
- both: `createdAt`, optional `appVersion`

No IP addresses, device IDs or request bodies are stored or logged. Logs are kept 14 days.

Most-searched terms, from AWS CloudShell:
```bash
aws dynamodb query --region eu-west-1 --table-name privacycard-events --key-condition-expression 'pk = :p' --expression-attribute-values '{":p":{"S":"search"}}' --query 'Items[].query.S' --output text | tr '\t' '\n' | tr 'A-Z' 'a-z' | sort | uniq -c | sort -rn | head -30
```

Reports per card:
```bash
aws dynamodb query --region eu-west-1 --table-name privacycard-events --key-condition-expression 'pk = :p' --expression-attribute-values '{":p":{"S":"report"}}' --query 'Items[].[storeId.S,worked.BOOL]' --output text | sort | uniq -c
```

## Test and deploy
```bash
python3 -m unittest backend/test_lambda_function.py
```
`deploy.sh` creates or updates everything and prints the URL. Run it where the AWS CLI is signed
in, for example in AWS CloudShell after uploading `deploy.sh` and `lambda_function.py`.
