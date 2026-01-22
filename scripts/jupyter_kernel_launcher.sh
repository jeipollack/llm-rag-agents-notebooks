#!/bin/bash
# -----------------------------------------------------------------------------
# Jupyter kernel launcher for LLM Hands-On (CC-IN2P3)
# -----------------------------------------------------------------------------

# Conda environment name
ENV_NAME="rag-env"

# Resolve env python dynamically
ENV_PYTHON="/sps/training/${USER}/.local/conda/envs/${ENV_NAME}/bin/python"

# ---- vLLM / GPU safety settings (CC-IN2P3 tested) ----
export VLLM_USE_TRITON=0
export VLLM_TORCH_COMPILE_LEVEL=0
export VLLM_COMPILE_DISABLED=1
export VLLM_WORKER_MULTIPROC_METHOD=spawn

export CUDA_VISIBLE_DEVICES=0
export CUDA_LAUNCH_BLOCKING=1

unset PYTHONPATH

exec "$ENV_PYTHON" -m ipykernel "$@"


