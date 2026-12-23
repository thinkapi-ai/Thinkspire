#!/usr/bin/env bash
# ThinkAPI Native Gemini Image Generation (/v1beta/models/{model}:generateContent)
#
# Usage:
#   export THINKAPI_API_ROOT="https://<your-assigned-thinkapi-host>"
#   export THINKAPI_API_KEY="sk-ThinkAPI_xxxxxxxx"
#   export THINKAPI_GEMINI_IMAGE_MODEL="<gemini-image-model-id>"
#   ./examples/gemini-image-generate.sh "宣纸水墨风格，雨后江南小桥与倒影，大面积留白"

set -euo pipefail

: "${THINKAPI_API_ROOT:?Set THINKAPI_API_ROOT}"
: "${THINKAPI_API_KEY:?Set THINKAPI_API_KEY}"
: "${THINKAPI_GEMINI_IMAGE_MODEL:?Set THINKAPI_GEMINI_IMAGE_MODEL}"

API_ROOT="${THINKAPI_API_ROOT%/}"
PROMPT="${1:-Ink wash on rice paper, misty canal bridge after rain, generous negative space}"

PAYLOAD=$(python3 - "${PROMPT}" <<'PY'
import json, sys
print(json.dumps({
    "contents": [{"parts": [{"text": sys.argv[1]}]}],
    "generationConfig": {"responseModalities": ["TEXT", "IMAGE"]},
}, ensure_ascii=False))
PY
)

curl -sS -i "${API_ROOT}/v1beta/models/${THINKAPI_GEMINI_IMAGE_MODEL}:generateContent" \
  -H "x-goog-api-key: ${THINKAPI_API_KEY}" \
  -H "Content-Type: application/json" \
  -d "${PAYLOAD}"
echo ""
