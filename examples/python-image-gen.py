"""Zero-dependency Python image generation helper for ThinkAPI (OpenAI & Gemini protocols).

Supports the same gateway endpoints used by ThinkSpire (https://thinkapi.ai/thinkspire):
  - OpenAI Images: POST /v1/images/generations
  - Native Gemini: POST /v1beta/models/{model}:generateContent

Usage:
    export THINKAPI_API_ROOT="https://<your-assigned-thinkapi-host>"
    export THINKAPI_API_KEY="sk-ThinkAPI_xxxxxxxx"
    python3 examples/python-image-gen.py --protocol openai --model <model-id> --output out.png "A sunlit ceramic cup"
"""

from __future__ import annotations

import argparse
import base64
import json
import os
import sys
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path
from typing import Any, Dict, Optional, Tuple


def normalize_root(raw: str) -> str:
    clean = raw.strip().rstrip("/")
    for suffix in ("/v1beta", "/v1"):
        if clean.endswith(suffix):
            clean = clean[: -len(suffix)].rstrip("/")
            break
    return clean


def post_json(url: str, headers: Dict[str, str], payload: Dict[str, Any], timeout: float = 120.0) -> Tuple[int, Optional[str], Any]:
    req_headers = {"Content-Type": "application/json", "User-Agent": "thinkspire-example/0.1"}
    req_headers.update(headers)
    req = urllib.request.Request(
        url,
        data=json.dumps(payload).encode("utf-8"),
        headers=req_headers,
        method="POST",
    )
    try:
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            req_id = resp.headers.get("X-Request-Id")
            body = json.loads(resp.read().decode("utf-8"))
            return resp.status, req_id, body
    except urllib.error.HTTPError as exc:
        req_id = exc.headers.get("X-Request-Id")
        raw = exc.read().decode("utf-8", errors="replace")
        return exc.code, req_id, raw


def extract_image_bytes(protocol: str, data: Any) -> Optional[bytes]:
    if not isinstance(data, dict):
        return None
    if protocol == "openai":
        items = data.get("data") or []
        if items and isinstance(items[0], dict):
            b64 = items[0].get("b64_json")
            if isinstance(b64, str) and b64:
                return base64.b64decode(b64)
            img_url = items[0].get("url")
            if isinstance(img_url, str) and img_url:
                with urllib.request.urlopen(img_url, timeout=60) as resp:
                    return resp.read()
        return None

    if protocol == "gemini":
        for cand in data.get("candidates") or []:
            content = (cand or {}).get("content") or {}
            for part in content.get("parts") or []:
                inline = (part or {}).get("inlineData") or (part or {}).get("inline_data")
                if isinstance(inline, dict) and inline.get("data"):
                    return base64.b64decode(inline["data"])
        return None

    return None


def main(argv: Optional[list[str]] = None) -> int:
    parser = argparse.ArgumentParser(description="Generate and save an image via ThinkAPI.")
    parser.add_argument("--protocol", choices=("openai", "gemini"), default="openai")
    parser.add_argument("--model", required=True, help="Image model ID")
    parser.add_argument("--size", default="1024x1024", help="Image size for OpenAI protocol (default: 1024x1024)")
    parser.add_argument("--quality", default="high", help="Quality level for OpenAI protocol (default: high)")
    parser.add_argument("--output", default="thinkspire-output.png", help="Output file path")
    parser.add_argument("--api-root", default=os.environ.get("THINKAPI_API_ROOT", ""))
    parser.add_argument("--api-key", default=os.environ.get("THINKAPI_API_KEY", ""))
    parser.add_argument("prompt", nargs="+", help="Image prompt")
    args = parser.parse_args(argv)

    if not args.api_root or not args.api_key:
        print("Error: set THINKAPI_API_ROOT and THINKAPI_API_KEY (or pass --api-root / --api-key).", file=sys.stderr)
        return 2

    root = normalize_root(args.api_root)
    prompt = " ".join(args.prompt)

    if args.protocol == "openai":
        url = f"{root}/v1/images/generations"
        headers = {"Authorization": f"Bearer {args.api_key}"}
        payload: Dict[str, Any] = {
            "model": args.model,
            "prompt": prompt,
            "size": args.size,
            "quality": args.quality,
            "n": 1,
        }
    else:
        encoded = urllib.parse.quote(args.model, safe="")
        url = f"{root}/v1beta/models/{encoded}:generateContent"
        headers = {"x-goog-api-key": args.api_key}
        payload = {
            "contents": [{"parts": [{"text": prompt}]}],
            "generationConfig": {"responseModalities": ["TEXT", "IMAGE"]},
        }

    status, req_id, body = post_json(url, headers, payload)
    print(f"HTTP {status} | X-Request-Id: {req_id}", file=sys.stderr)
    if not (200 <= status < 300):
        print(body, file=sys.stderr)
        return 1

    img_bytes = extract_image_bytes(args.protocol, body)
    if not img_bytes:
        print("No image payload returned; raw response:", file=sys.stderr)
        print(json.dumps(body, ensure_ascii=False, indent=2))
        return 1

    out_path = Path(args.output)
    out_path.write_bytes(img_bytes)
    print(f"Saved {len(img_bytes)} bytes to {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
