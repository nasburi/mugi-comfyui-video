# Wan2.2 TI2V-5B GGUF quantized baked-in image (small, ~11-12GB total).
FROM ghcr.io/saladtechnologies/comfyui-api:comfy0.12.3-api1.17.1-torch2.8.0-cuda12.8-runtime
RUN apt-get update && apt-get install -y --no-install-recommends git && rm -rf /var/lib/apt/lists/* && \
    git clone --depth 1 https://github.com/city96/ComfyUI-GGUF /opt/ComfyUI/custom_nodes/ComfyUI-GGUF && \
    pip install --no-cache-dir gguf>=0.13.0 || pip install --no-cache-dir --break-system-packages gguf>=0.13.0
RUN mkdir -p /opt/ComfyUI/models/diffusion_models && curl -fL --retry 3 -o /opt/ComfyUI/models/diffusion_models/Wan2.2-TI2V-5B-Q5_K_M.gguf https://huggingface.co/QuantStack/Wan2.2-TI2V-5B-GGUF/resolve/main/Wan2.2-TI2V-5B-Q5_K_M.gguf
RUN mkdir -p /opt/ComfyUI/models/text_encoders && curl -fL --retry 3 -o /opt/ComfyUI/models/text_encoders/umt5-xxl-encoder-Q4_K_M.gguf https://huggingface.co/city96/umt5-xxl-encoder-gguf/resolve/main/umt5-xxl-encoder-Q4_K_M.gguf
RUN mkdir -p /opt/ComfyUI/models/vae && curl -fL --retry 3 -o /opt/ComfyUI/models/vae/wan2.2_vae.safetensors https://huggingface.co/Comfy-Org/Wan_2.2_ComfyUI_Repackaged/resolve/main/split_files/vae/wan2.2_vae.safetensors
EXPOSE 3000
CMD ["./comfyui-api"]
