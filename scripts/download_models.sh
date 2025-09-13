#!/usr/bin/env bash
set -e

MODELS="/workspace/ComfyUI/models"
CKPT="${MODELS}/checkpoints"
VAE="${MODELS}/vae"
AD="${MODELS}/animatediff"
IPA="${MODELS}/ipadapter"
CNET="${MODELS}/controlnet"
LORA="${MODELS}/loras"

mkdir -p "$CKPT" "$VAE" "$AD" "$IPA" "$CNET" "$LORA"

# Helper to fetch a single URL if provided
fetch_if_set () {
  local url="$1"
  local outdir="$2"
  if [ -n "$url" ]; then
    echo "[download] $url -> $outdir"
    cd "$outdir"
    # Try curl then wget
    (curl -L -O "$url" || wget -c "$url") || echo "[warn] Could not download $url"
  fi
}

fetch_if_set "$BASE_CHECKPOINT" "$CKPT"
fetch_if_set "$VAE_URL" "$VAE"
fetch_if_set "$ANIMATEDIFF_MM_URL" "$AD"
fetch_if_set "$IPADAPTER_FACEID_URL" "$IPA"
fetch_if_set "$CONTROLNET_OPENPOSE_URL" "$CNET"
fetch_if_set "$CHAR_LORA_URL" "$LORA"
