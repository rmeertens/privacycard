"""Run with: python3 -m unittest backend/test_lambda_function.py (from the repo root)."""
import json
import os
import sys
import types
import unittest

# Stub boto3 so the handler can be tested without AWS.
saved = []
fake_table = types.SimpleNamespace(put_item=lambda Item: saved.append(Item))
sys.modules["boto3"] = types.SimpleNamespace(resource=lambda _: types.SimpleNamespace(Table=lambda _: fake_table))
os.environ["TABLE_NAME"] = "test"
sys.path.insert(0, os.path.dirname(__file__))
import lambda_function as fn  # noqa: E402


def call(body, method="POST"):
    return fn.lambda_handler({"body": json.dumps(body) if not isinstance(body, str) else body,
                              "requestContext": {"http": {"method": method}}}, None)


class LambdaTests(unittest.TestCase):
    def setUp(self):
        saved.clear()

    def test_search_is_stored_normalised(self):
        self.assertEqual(call({"type": "search", "query": "  Albert   Heijn ", "appVersion": "1.1"})["statusCode"], 200)
        self.assertEqual(saved[0]["query"], "Albert Heijn")
        self.assertEqual(saved[0]["pk"], "search")
        self.assertEqual(saved[0]["appVersion"], "1.1")

    def test_report_is_stored(self):
        self.assertEqual(call({"type": "report", "storeId": "tesco", "worked": False})["statusCode"], 200)
        self.assertEqual((saved[0]["pk"], saved[0]["storeId"], saved[0]["worked"]), ("report", "tesco", False))

    def test_long_query_is_truncated(self):
        call({"type": "search", "query": "x" * 500})
        self.assertEqual(len(saved[0]["query"]), 100)

    def test_rejects_bad_input(self):
        for body in [{"type": "nope"}, {"type": "search", "query": ""}, {"type": "report", "storeId": "../x", "worked": True},
                     {"type": "report", "storeId": "tesco", "worked": "yes"}, "not json", "[1]", "x" * 3000]:
            self.assertEqual(call(body)["statusCode"], 400, body)
        self.assertEqual(call({"type": "search", "query": "a"}, method="GET")["statusCode"], 400)
        self.assertEqual(saved, [])

    def test_bad_app_version_is_dropped(self):
        call({"type": "search", "query": "lidl", "appVersion": "<script>"})
        self.assertNotIn("appVersion", saved[0])


if __name__ == "__main__":
    unittest.main()
