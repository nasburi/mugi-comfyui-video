# Wan2.2 TI2V-5B baked-in ComfyUI image for SaladCloud video test.
# Base matches the running mugi-comfyui group image.
FROM ghcr.io/saladtechnologies/comfyui-api:comfy0.12.3-api1.17.1-torch2.8.0-cuda12.8-runtime

ARG HF=https://huggingface.co/Comfy-Org/Wan_2.2_ComfyUI_Repackaged/resolve/main/split_files
# Separate layers per model (GHCR layer cap 10GB each).
RUN mkdir -p /opt/ComfyUI/models/diffusion_models && \
    curl -fL --retry 3 -o /opt/ComfyUI/models/diffusion_models/wan2.2_ti2v_5B_fp16.safetensors \
      $HF/diffusion_models/wan2.2_ti2v_5B_fp16.safetensors
RUN mkdir -p /opt/ComfyUI/models/text_encoders && \
    curl -fL --retry 3 -o /opt/ComfyUI/models/text_encoders/umt5_xxl_fp8_e4m3fn_scaled.safetensors \
      $HF/text_encoders/umt5_xxl_fp8_e4m3fn_scaled.safetensors
RUN mkdir -p /opt/ComfyUI/models/vae && \
    curl -fL --retry 3 -o /opt/ComfyUI/models/vae/wan2.2_vae.safetensors \
      $HF/vae/wan2.2_vae.safetensors
EXPOSE 3000
CMD ["./comfyui-api"]
