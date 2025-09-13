# Minimal CUDA runtime base
FROM nvidia/cuda:12.1.1-cudnn8-runtime-ubuntu22.04

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    WORKDIR=/workspace

WORKDIR ${WORKDIR}

# System deps
RUN apt-get update && apt-get install -y --no-install-recommends \
    git wget curl ca-certificates \
    python3 python3-venv python3-pip \
    ffmpeg libgl1 libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

# Create directories
RUN mkdir -p /workspace/ComfyUI /workspace/output /workspace/data/char_ref /workspace/data/poses

# Clone ComfyUI
RUN git clone --depth=1 https://github.com/comfyanonymous/ComfyUI.git /workspace/ComfyUI

# Python env (system Python is fine on RunPod images, use venv for safety)
RUN python3 -m venv /workspace/venv
ENV PATH=/workspace/venv/bin:$PATH

# Install base requirements
RUN pip install --upgrade pip wheel setuptools
RUN pip install -r /workspace/ComfyUI/requirements.txt

# Copy helper scripts
COPY scripts/install_custom_nodes.sh /workspace/install_custom_nodes.sh
COPY scripts/download_models.sh /workspace/download_models.sh
COPY start.sh /workspace/start.sh
RUN chmod +x /workspace/*.sh

# Expose ComfyUI UI port
EXPOSE 8188

CMD ["/workspace/start.sh"]
