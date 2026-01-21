# ============================
# Configuration
# ============================

ENV_NAME := rag-env
PYTHON_VERSION := 3.10

KERNEL_NAME := rag-env
KERNEL_DISPLAY := 🚀 RAG Workshop
KERNEL_DIR := $(HOME)/.local/share/jupyter/kernels/$(KERNEL_NAME)
LAUNCHER := $(KERNEL_DIR)/launcher.sh
LOGO_SRC := images/sgs-rag-logo.png

CONDA := conda

# ============================
# Targets
# ============================

.PHONY: help env kernel clean

help:
	@echo "Available targets:"
	@echo "  make env     - Create conda environment"
	@echo "  make kernel  - Register Jupyter kernel"
	@echo "  make clean   - Remove environment and kernel"

env:
	module load conda && \
	$(CONDA) create -y -n $(ENV_NAME) python=$(PYTHON_VERSION) && \
	$(CONDA) run -n $(ENV_NAME) pip install -r requirements.txt

kernel:
	@echo "🔧 Installing Jupyter kernel: $(KERNEL_DISPLAY)"
	mkdir -p $(KERNEL_DIR)
	cp scripts/jupyter_kernel_launcher.sh $(LAUNCHER)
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

