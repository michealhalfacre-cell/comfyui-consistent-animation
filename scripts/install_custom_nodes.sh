#!/usr/bin/env bash
set -e

ROOT="/workspace/ComfyUI/custom_nodes"

mkdir -p "$ROOT"
cd "$ROOT"

# AnimateDiff-Evolved
if [ ! -d "ComfyUI-AnimateDiff-Evolved" ]; then
  git clone --depth=1 https://github.com/Kosinkadink/ComfyUI-AnimateDiff-Evolved.git
fi

# IP-Adapter-Plus
if [ ! -d "ComfyUI-IPAdapter-Plus" ]; then
  git clone --depth=1 https://github.com/cubiq/ComfyUI-IPAdapter-Plus.git
fi

# Impact Pack
if [ ! -d "ComfyUI-Impact-Pack" ]; then
  git clone --depth=1 https://github.com/ltdrdata/ComfyUI-Impact-Pack.git
fi

# ControlNet (LLLite or Advanced). We'll pull Advanced as default.
if [ ! -d "ComfyUI-Advanced-ControlNet" ]; then
  git clone --depth=1 https://github.com/Kosinkadink/ComfyUI-Advanced-ControlNet.git
fi

# Video Helper Suite
if [ ! -d "ComfyUI-VideoHelperSuite" ]; then
  git clone --depth=1 https://github.com/Kosinkadink/ComfyUI-VideoHelperSuite.git
fi

# OpenPose (commonly bundled via ControlNet; include a basic loader if needed)
# Many forks provide OpenPose preprocessors; we rely on ControlNet pack here.
