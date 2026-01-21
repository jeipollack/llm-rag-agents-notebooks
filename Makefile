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

# Set conda directories for workshop
export CONDA_ENVS_DIRS := $(HOME)/.local/conda/envs
export CONDA_PKGS_DIRS := $(HOME)/.local/conda/pkgs

# ============================
# Targets
# ============================

.PHONY: help bootstrap setup env kernel reset clean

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


setup:
	@echo "Configuring conda to use conda-forge..."
	module load conda && \
	conda config --add channels conda-forge && \
	conda config --set channel_priority strict
	@echo "✅ Conda configured"


env: bootstrap
	@echo "Creating conda environment: $(ENV_NAME)"
	module load conda && \
	$(CONDA) tos accept --override-channels --channel https://repo.anaconda.com/pkgs/main && \
	$(CONDA) tos accept --override-channels --channel https://repo.anaconda.com/pkgs/r && \
	$(CONDA) create -y -n $(ENV_NAME) python=$(PYTHON_VERSION) -c conda-forge --solver=classic
	@echo "Installing Python packages..."
	bash -c "module load conda && source $$(conda info --base)/etc/profile.d/conda.sh && conda activate $(ENV_NAME) && pip install --no-cache-dir -r requirements.txt"
	@echo "✅ Environment $(ENV_NAME) created successfully"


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
	@echo "  - Conda env: $(ENV_NAME)"
	@echo "  - Jupyter kernel: $(KERNEL_NAME)"
	@echo ""
	@read -p "Continue? [y/N] " ans; \
	if [ "$$ans" != "y" ]; then echo "Aborted."; exit 1; fi

	@$(MAKE) clean
	@$(MAKE) env
	@$(MAKE) kernel

	@echo "✅ Reset complete"


clean:
	module load conda && \
	$(CONDA) remove -y -n $(ENV_NAME) --all || true && \
	jupyter kernelspec remove -f $(KERNEL_NAME) || true

