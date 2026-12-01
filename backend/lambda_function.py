"""PrivacyCard feedback endpoint (AWS Lambda behind a function URL).

Accepts two kinds of anonymous events from the iPhone app and stores them in DynamoDB:
  {"type": "search", "query": "tesco"}
  {"type": "report", "storeId": "tesco", "worked": true}
Both may include "appVersion". No device IDs, IP addresses or request bodies are logged or stored.
"""
import base64
import json
import os
import re
import uuid
from datetime import datetime, timezone

import boto3

TABLE = boto3.resource("dynamodb").Table(os.environ["TABLE_NAME"])
STORE_ID = re.compile(r"^[a-z0-9-]{1,64}$")
MAX_BODY = 2048


def _response(status, body=None):
    return {
        "statusCode": status,
        "headers": {"content-type": "application/json"},
        "body": json.dumps(body or {}),
    }


def parse(event):
    """Returns a validated item (without keys) or raises ValueError."""
    method = event.get("requestContext", {}).get("http", {}).get("method", "POST")
    if method != "POST":
        raise ValueError("POST only")
    raw = event.get("body") or ""
    if event.get("isBase64Encoded"):
        raw = base64.b64decode(raw).decode("utf-8")
    if len(raw) > MAX_BODY:
        raise ValueError("body too large")
    data = json.loads(raw)
    if not isinstance(data, dict):
        raise ValueError("expected an object")

    item = {"type": data.get("type")}
    if item["type"] == "search":
        query = data.get("query")
        if not isinstance(query, str) or not query.strip():
            raise ValueError("query required")
        item["query"] = " ".join(query.split())[:100]
    elif item["type"] == "report":
        store_id, worked = data.get("storeId"), data.get("worked")
        if not isinstance(store_id, str) or not STORE_ID.match(store_id):
            raise ValueError("bad storeId")
        if not isinstance(worked, bool):
            raise ValueError("worked must be true or false")
        item["storeId"], item["worked"] = store_id, worked
    else:
        raise ValueError("type must be search or report")

    version = data.get("appVersion")
    if isinstance(version, str) and re.fullmatch(r"[0-9A-Za-z.\-]{1,16}", version):
        item["appVersion"] = version
    return item


def lambda_handler(event, context):
    try:
        item = parse(event)
    except (ValueError, UnicodeDecodeError) as e:  # JSONDecodeError is a ValueError
        return _response(400, {"error": str(e)})
    now = datetime.now(timezone.utc).isoformat(timespec="milliseconds")
    item["pk"] = item["type"]
    item["sk"] = f"{now}#{uuid.uuid4()}"
    item["createdAt"] = now
    TABLE.put_item(Item=item)
    return _response(200, {"ok": True})
