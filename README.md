# RunPod Template: ComfyUI – Consistent Character Animation

A ready-to-run ComfyUI environment focused on **character consistency** for animated videos using:

- **AnimateDiff-Evolved** (temporal motion)
- **IP-Adapter-Plus (FaceID)** (identity lock)
- **ControlNet OpenPose** (pose/gesture control)
- **Impact Pack** (workflow QoL)
- **VideoHelperSuite** (frames → MP4)

ComfyUI serves on **port 8188**.

## What this template does
- Installs ComfyUI + required custom nodes on container start
- Optionally auto-downloads model files via environment URLs (or you can upload models)
- Launches ComfyUI with GPU, ready for you to import a workflow JSON

## Paths
- ComfyUI root: `/workspace/ComfyUI`
- Models:
  - Checkpoints: `/workspace/ComfyUI/models/checkpoints/`
  - VAE: `/workspace/ComfyUI/models/vae/`
  - AnimateDiff: `/workspace/ComfyUI/models/animatediff/`
  - IP-Adapter: `/workspace/ComfyUI/models/ipadapter/`
  - ControlNet: `/workspace/ComfyUI/models/controlnet/`
  - LoRA: `/workspace/ComfyUI/models/loras/`
- Data:
  - Character refs: `/workspace/data/char_ref/`
  - Pose frames: `/workspace/data/poses/`
  - Outputs: `/workspace/output/`

## Quick Start
1. Deploy on RunPod with a GPU (L40S/4090/H100 recommended).
2. (Optional) Fill env URLs (checkpoint/vae/motion/ip-adapter/controlnet/lora) for auto-download.
3. Open the web UI (port 8188).
4. Import your workflow JSON (e.g., pose-driven + FaceID) and set model nodes to the above paths.

## Notes
- This template **does not bundle weights**. Provide URLs or upload your own.
- For gated downloads, set `HF_TOKEN` if using `huggingface-cli`–style URLs.
- Bring your **character LoRA** for best identity stability, or rely on FaceID + strong refs.

## Hub Listing Polish (for discoverability)
- **Title**: ComfyUI | Consistent Character Animation (AnimateDiff + FaceID)
- **Short tagline**: Identity‑stable animation for characters in ComfyUI.
- **Keywords**: comfyui, animatediff, ip‑adapter, faceid, controlnet, openpose, lora, sd15, animation, video
- **Screenshots**: Add 2–3 PNGs (UI running, sample frames, workflow graph).
- **Docs**: Mention included workflows: `workflows/Pose_Driven_Consistent_Animation.json`, `workflows/Reference_Lock_Consistent_Animation.json`.
- **Recommended GPUs**: L40S / 4090 for iterative work; A100/H100 for large batches.
