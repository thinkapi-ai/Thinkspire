#!/usr/bin/env bash
# ThinkAPI OpenAI-compatible Image Generation (/v1/images/generations)
# Docs: https://thinkapi.ai/zh/docs/endpoints
#
# Usage:
#   export THINKAPI_API_ROOT="https://<your-assigned-thinkapi-host>"
#   export THINKAPI_API_KEY="sk-ThinkAPI_xxxxxxxx"
#   export THINKAPI_IMAGE_MODEL="<image-model-id>"
#   ./examples/openai-image-generate.sh "极简产品摄影，磨砂玻璃咖啡杯，柔和晨光棚拍"

set -euo pipefail

: "${THINKAPI_API_ROOT:?Set THINKAPI_API_ROOT from https://thinkapi.ai/app/keys}"
: "${THINKAPI_API_KEY:?Set THINKAPI_API_KEY (sk-ThinkAPI_...)}"
: "${THINKAPI_IMAGE_MODEL:?Set THINKAPI_IMAGE_MODEL}"

API_ROOT="${THINKAPI_API_ROOT%/}"
PROMPT="${1:-Minimal studio product photography of a frosted glass coffee cup in soft morning light}"
SIZE="${THINKAPI_IMAGE_SIZE:-1024x1024}"
QUALITY="${THINKAPI_IMAGE_QUALITY:-high}"

PAYLOAD=$(python3 - "${THINKAPI_IMAGE_MODEL}" "${PROMPT}" "${SIZE}" "${QUALITY}" <<'PY'
import json, sys
print(json.dumps({
    "model": sys.argv[1],
    "prompt": sys.argv[2],
    "size": sys.argv[3],
    "quality": sys.argv[4],
    "n": 1,
}, ensure_ascii=False))
PY
)

curl -sS -i "${API_ROOT}/v1/images/generations" \
  -H "Authorization: Bearer ${THINKAPI_API_KEY}" \
  -H "Content-Type: application/json" \
  -d "${PAYLOAD}"
echo ""
