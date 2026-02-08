# ============================
# Load environment configuration
# ============================
-include .env
export

# ============================
# Configuration
# ============================
ENV_NAME := rag-env
PYTHON_VERSION := 3.11

KERNEL_NAME := rag-env
KERNEL_DISPLAY := 🚀 RAG Workshop
KERNEL_DIR := $(HOME)/.local/share/jupyter/kernels/$(KERNEL_NAME)
LAUNCHER := $(KERNEL_DIR)/launcher.sh
LOGO_SRC := images/sgs-rag-logo.png
CONDA := conda

# ============================
# Paths (override in .env)
# ============================
REPO_PATH ?= $(shell pwd)
CONDA_PREFIX ?= $(HOME)/miniconda3
MODEL_CACHE_DIR ?= $(HOME)/.cache/huggingface

# Optional: symlink for JupyterHub visibility (CC-IN2P3 specific)
JUPYTER_SYMLINK ?= 

# Set conda directories
export CONDA_ENVS_DIRS := $(CONDA_PREFIX)/envs
export CONDA_PKGS_DIRS := $(CONDA_PREFIX)/pkgs
export HF_HOME := $(MODEL_CACHE_DIR)
export TRANSFORMERS_CACHE := $(MODEL_CACHE_DIR)

# ============================
# Targets
# ============================
.PHONY: help setup-symlink env kernel clean

help:
	@echo "Available targets:"
	@echo "  make env           - Create conda environment"
	@echo "  make kernel        - Register Jupyter kernel"
	@echo "  make setup-symlink - Create JupyterHub symlink (CC-IN2P3 only)"
	@echo "  make clean         - Remove environment and kernel"

setup-symlink:
	@if [ -z "$(JUPYTER_SYMLINK)" ]; then \
		echo "⚠️  JUPYTER_SYMLINK not set in .env - skipping"; \
		exit 0; \
	fi
	@if [ ! -L $(JUPYTER_SYMLINK) ]; then \
		echo "Creating symlink $(JUPYTER_SYMLINK) -> $(REPO_PATH)"; \
		ln -s $(REPO_PATH) $(JUPYTER_SYMLINK); \
	else \
		echo "Symlink $(JUPYTER_SYMLINK) already exists"; \
	fi
	@echo "✅ Symlink setup complete"

env:
	@echo "Creating conda environment: $(ENV_NAME)"
	@echo "Conda prefix: $(CONDA_PREFIX)"
	module load conda && \
	$(CONDA) tos accept --override-channels --channel https://repo.anaconda.com/pkgs/main && \
	$(CONDA) tos accept --override-channels --channel https://repo.anaconda.com/pkgs/r && \
	$(CONDA) create -y -n $(ENV_NAME) python=$(PYTHON_VERSION) -c conda-forge --solver=classic
	@echo "Installing Python packages..."
	bash -c "module load conda && conda activate $(ENV_NAME) && pip install --no-cache-dir -r requirements.txt"
	@echo "✅ Environment $(ENV_NAME) created successfully"

kernel:
	@echo "🔧 Installing Jupyter kernel: $(KERNEL_DISPLAY)"
	mkdir -p $(KERNEL_DIR)
	
	# Create launcher with environment variables baked in
	@echo '#!/bin/bash' > $(LAUNCHER)
	@echo '# Jupyter kernel launcher for LLM tutorials' >> $(LAUNCHER)
	@echo '' >> $(LAUNCHER)
	@echo '# Environment variables' >> $(LAUNCHER)
	@echo 'export CONDA_PREFIX="$(CONDA_PREFIX)"' >> $(LAUNCHER)
	@echo 'export MODEL_CACHE_DIR="$(MODEL_CACHE_DIR)"' >> $(LAUNCHER)
	@echo 'export HF_HOME="$(MODEL_CACHE_DIR)"' >> $(LAUNCHER)
	@echo 'export HF_HUB_CACHE="$(MODEL_CACHE_DIR)"' >> $(LAUNCHER)
	@echo '' >> $(LAUNCHER)
	@echo '# Conda environment' >> $(LAUNCHER)
	@echo 'ENV_NAME="rag-env"' >> $(LAUNCHER)
	@echo 'ENV_PYTHON="$(CONDA_PREFIX)/envs/$${ENV_NAME}/bin/python"' >> $(LAUNCHER)
	@echo '' >> $(LAUNCHER)
	@echo '# vLLM / GPU safety settings' >> $(LAUNCHER)
	@echo 'export VLLM_USE_TRITON=0' >> $(LAUNCHER)
	@echo 'export VLLM_TORCH_COMPILE_LEVEL=0' >> $(LAUNCHER)
	@echo 'export VLLM_COMPILE_DISABLED=1' >> $(LAUNCHER)
	@echo 'export VLLM_WORKER_MULTIPROC_METHOD=spawn' >> $(LAUNCHER)
	@echo 'export CUDA_VISIBLE_DEVICES=0' >> $(LAUNCHER)
	@echo 'export CUDA_LAUNCH_BLOCKING=1' >> $(LAUNCHER)
	@echo '' >> $(LAUNCHER)
	@echo 'unset PYTHONPATH' >> $(LAUNCHER)
	@echo 'exec "$$ENV_PYTHON" -m ipykernel "$$@"' >> $(LAUNCHER)
	
	chmod +x $(LAUNCHER)
	cp $(LOGO_SRC) $(KERNEL_DIR)/logo-64x64.png || true
	cp $(LOGO_SRC) $(KERNEL_DIR)/logo-32x32.png || true
	@printf '{\n  "argv": ["$(LAUNCHER)", "-f", "{connection_file}"],\n  "display_name": "$(KERNEL_DISPLAY)",\n  "language": "python"\n}\n' > $(KERNEL_DIR)/kernel.json
	@echo "✅ Kernel installed in $(KERNEL_DIR)"
	@echo "➡ Restart Jupyter to see the new kernel"


clean:
	module load conda && \
	$(CONDA) remove -y -n $(ENV_NAME) --all || true && \
	jupyter kernelspec remove -f $(KERNEL_NAME) || true

