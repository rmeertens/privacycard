#!/usr/bin/env python3
"""Regenerate the linear bar strings embedded in source/Stores.mc.

Reads stores.js (the web app's source of truth), encodes each CODE128 or EAN13
entry, and prints a Monkey C snippet you can paste
into Stores.all().

Usage:
    pip install python-barcode
    python3 tools/gen_bars.py
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

try:
    from barcode import Code128
except ImportError:
    sys.exit("Install python-barcode first: pip install python-barcode")

ROOT = Path(__file__).resolve().parents[2]
STORES_JS = ROOT / "stores.js"


def parse_stores_js(text: str) -> list[dict]:
    # stores.js is plain JS with trailing commas removed; pull the array
    # literal out and coerce it into JSON.
    match = re.search(r"\[(.*)\]", text, re.S)
    if not match:
        raise SystemExit("Could not find array literal in stores.js")
    body = "[" + match.group(1) + "]"
    body = re.sub(r"//[^\n]*", "", body)
    body = re.sub(r",(\s*[}\]])", r"\1", body)
    body = re.sub(r"(\w+):", r'"\1":', body)
    return json.loads(body)


def itf_bars(code: str) -> str:
    if not re.fullmatch(r"\d+", code) or len(code) % 2:
        raise ValueError("ITF must contain an even number of digits")
    patterns = ["00110", "10001", "01001", "11000", "00101", "10100", "01100", "00011", "10010", "01010"]
    out = "1010"
    for pos in range(0, len(code), 2):
        bars = patterns[int(code[pos])]
        spaces = patterns[int(code[pos + 1])]
        for bar, space in zip(bars, spaces):
            out += ("111" if bar == "1" else "1") + ("000" if space == "1" else "0")
    return out + "11101"


def ean13_bars(code: str) -> str:
    if not re.fullmatch(r"\d{13}", code):
        raise ValueError("EAN13 must contain exactly 13 digits")
    digits = [int(ch) for ch in code]
    check = (10 - (sum(digits[0:12:2]) + 3 * sum(digits[1:12:2])) % 10) % 10
    if check != digits[12]:
        raise ValueError("Invalid EAN13 checksum")

    left_odd = ["0001101", "0011001", "0010011", "0111101", "0100011", "0110001", "0101111", "0111011", "0110111", "0001011"]
    left_even = ["0100111", "0110011", "0011011", "0100001", "0011101", "0111001", "0000101", "0010001", "0001001", "0010111"]
    right = ["1110010", "1100110", "1101100", "1000010", "1011100", "1001110", "1010000", "1000100", "1001000", "1110100"]
    parity = ["111111", "110100", "110010", "110001", "101100", "100110", "100011", "101010", "101001", "100101"]

    out = "101"
    for pos in range(1, 7):
        table = left_odd if parity[digits[0]][pos - 1] == "1" else left_even
        out += table[digits[pos]]
    out += "01010"
    for pos in range(7, 13):
        out += right[digits[pos]]
    return out + "101"


def main() -> int:
    stores = parse_stores_js(STORES_JS.read_text())
    for s in stores:
        if s["format"] == "CODE128":
            bars = Code128(s["code"], writer=None).build()[0]
        elif s["format"] == "EAN13":
            bars = ean13_bars(s["code"])
        elif s["format"] == "ITF":
            bars = itf_bars(s["code"])
        else:
            bars = ""
        print(f'// {s["name"]}')
        print(f'// :bars => "{bars}"')
        print()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
