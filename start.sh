#!/usr/bin/env bash
set -e

export PYTHONUNBUFFERED=1
export WORKDIR=/workspace
export COMFYUI_DIR=/workspace/ComfyUI

# Install custom nodes (idempotent)
/workspace/install_custom_nodes.sh

# Optionally download models from env URLs
/workspace/download_models.sh || true

# Print key paths for debugging
echo "Models in: ${COMFYUI_DIR}/models"
echo "Custom nodes in: ${COMFYUI_DIR}/custom_nodes"
echo "Output in: /workspace/output"

# Launch ComfyUI
cd "${COMFYUI_DIR}"
exec /workspace/venv/bin/python main.py --listen 0.0.0.0 --port 8188
