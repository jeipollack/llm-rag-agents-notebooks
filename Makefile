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
# Paths
# ============================

TRAINING_ROOT := /sps/training/$(USER)
HOME_TRAINING := $(HOME)/training

# ============================
# Targets
# ============================

.PHONY: help bootstrap kernel reset clean

help:
	@echo "Available targets:"
	@echo "  make bootstrap - Prepare training workspace (run once)"
	@echo "  make setup   - Configure conda channels (first time only)"
	@echo "  make env     - Create conda environment"
	@echo "  make kernel  - Register Jupyter kernel"
	@echo "  make clean   - Remove environment and kernel"


bootstrap:
	@echo "🔧 Bootstrapping workshop workspace"
	@mkdir -p $(TRAINING_ROOT)
	@if [ ! -L $(HOME_TRAINING) ]; then \
		echo "Creating symlink $(HOME_TRAINING) -> $(TRAINING_ROOT)"; \
		ln -s $(TRAINING_ROOT) $(HOME_TRAINING); \
	else \
		echo "Symlink $(HOME_TRAINING) already exists"; \
	fi
	@echo "✅ Bootstrap complete"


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


reset:
	@echo "♻️ Resetting workshop environment"
	@echo "This will REMOVE:"
	@echo "  - Jupyter kernel: $(KERNEL_NAME)"
	@echo ""
	@read -p "Continue? [y/N] " ans; \
	if [ "$$ans" != "y" ]; then echo "Aborted."; exit 1; fi

	@$(MAKE) clean
	@$(MAKE) kernel

	@echo "✅ Reset complete"


clean:
	module load conda && \
	jupyter kernelspec remove -f $(KERNEL_NAME) || true

