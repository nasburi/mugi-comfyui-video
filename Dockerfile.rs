# id87 RS MultiCharacter Sampler image for SaladCloud.
# Base: Salad comfyui-api wrapper (api 1.19.2) on ComfyUI 0.35.0 / torch 2.13 / cuda 13.0.
# ComfyUI is upgraded in place to v0.46.4 (latest patch in the RS-verified 0.41-0.46 range;
# Salad stock latest 0.35.0 failed to import RS, see id87 trial report 2026-12-26).
# RS is pinned to the vetted commit. No models baked in (manifest places them at startup),
# no secrets. Model Boost stays at its default (off); bundled CUDA kernel zips are not executed.
FROM ghcr.io/saladtechnologies/comfyui-api:comfy0.35.0-api1.19.2-torch2.13.0-cuda13.0-runtime

WORKDIR /opt/ComfyUI

RUN git fetch --depth 1 origin tag v0.46.4 && \
    git checkout v0.46.4 && \
    git describe --tags

RUN uv pip install --system --no-cache-dir -c /opt/pytorch-constraints.txt -r requirements.txt

RUN git clone https://github.com/raspie10032/ComfyUI_RS_MultiCharacter_Sampler.git \
      custom_nodes/ComfyUI_RS_MultiCharacter_Sampler && \
    git -C custom_nodes/ComfyUI_RS_MultiCharacter_Sampler checkout ff28f9dd1fd746fc9f1dcac9ace6b7b75d4252cc && \
    git -C custom_nodes/ComfyUI_RS_MultiCharacter_Sampler rev-parse HEAD

RUN python -c "import importlib.util as u; assert all(u.find_spec(m) for m in ('comfy.quant_ops','comfy.patcher_extension','comfy.sampler_helpers')); print('core api present')" && \
    test -f custom_nodes/ComfyUI_RS_MultiCharacter_Sampler/__init__.py

EXPOSE 3000
CMD ["./comfyui-api"]
