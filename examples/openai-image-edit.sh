#!/usr/bin/env bash
# ThinkAPI OpenAI-compatible Image Edit / Mask Inpainting (/v1/images/edits)
# OpenAI mask convention: transparent pixels = region to edit, opaque pixels = preserve.
#
# Usage:
#   export THINKAPI_API_ROOT="https://<your-assigned-thinkapi-host>"
#   export THINKAPI_API_KEY="sk-ThinkAPI_xxxxxxxx"
#   export THINKAPI_IMAGE_MODEL="<image-model-id>"
#   ./examples/openai-image-edit.sh input.png "将背景换成清晨雨后的东京街道" [mask.png]

set -euo pipefail

: "${THINKAPI_API_ROOT:?Set THINKAPI_API_ROOT}"
: "${THINKAPI_API_KEY:?Set THINKAPI_API_KEY}"
: "${THINKAPI_IMAGE_MODEL:?Set THINKAPI_IMAGE_MODEL}"

IMAGE_PATH="${1:?Usage: openai-image-edit.sh <image.png> <prompt> [mask.png]}"
PROMPT="${2:?Usage: openai-image-edit.sh <image.png> <prompt> [mask.png]}"
MASK_PATH="${3:-}"
API_ROOT="${THINKAPI_API_ROOT%/}"

ARGS=(
  -sS -i "${API_ROOT}/v1/images/edits"
  -H "Authorization: Bearer ${THINKAPI_API_KEY}"
  -F "model=${THINKAPI_IMAGE_MODEL}"
  -F "prompt=${PROMPT}"
  -F "image=@${IMAGE_PATH}"
)

if [[ -n "${MASK_PATH}" ]]; then
  ARGS+=(-F "mask=@${MASK_PATH}")
fi

curl "${ARGS[@]}"
echo ""
