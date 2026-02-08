# DevWS10_LLMs_Hands_On

Beginner-friendly tutorials for building LLM applications: **prompting**, **embeddings**, **chunking**, **RAG**, and **agents**.

Originally designed for **CC-IN2P3 (SDC-FR)**, but adaptable to other HPC systems or local GPU environments.

You are welcome to fork this repository and adapt the notebooks for your own use.

---

## 🖥️ Platform Requirements

### Supported Environments:
- **HPC clusters** with GPU access (tested on CC-IN2P3)
- **Local machines** with compatible GPUs (see vLLM compatibility below)

### GPU Requirements:
- NVIDIA GPU with **≥24GB VRAM** recommended (48GB for larger models)
- **vLLM compatibility:** Check [supported architectures](https://docs.vllm.ai/en/latest/getting_started/installation.html)
  - Supported: A100, H100, L40S, RTX 4090, etc.
  - Not supported: older architectures (pre-Ampere)

---

## 🚀 Quick Start

### For CC-IN2P3 Users

<details>
<summary>Click to expand CC-IN2P3-specific instructions</summary>

#### 1️⃣ SSH into CC-IN2P3
```bash
ssh -o PubkeyAuthentication=no your_username@cca.in2p3.fr
```

#### 2️⃣ Clone the repository
```bash
git clone git@gitlab.euclid-sgs.uk:sy-tools/st-ai-agents/devws10_llms_hands_on.git
cd devws10_llms_hands_on
```

#### 3️⃣ Configure environment
```bash
cp .env.example .env
# Edit .env and set:
#   REPO_PATH=/path/to/repo
#   CONDA_PREFIX=/sps/euclid/Users/$USER/.local/conda
#   MODEL_CACHE_DIR=/sps/euclid/ST/sgs_ai/huggingface
#   JUPYTER_SYMLINK=$HOME/llm-workshop  # Makes repo visible in JupyterHub

source .env
```

#### 4️⃣ Setup
```bash
make env              # Creates conda environment
make kernel           # Registers Jupyter kernel
make setup-symlink    # Optional: creates JupyterHub symlink
```

#### 5️⃣ Launch Jupyter

- Go to https://notebook.cc.in2p3.fr/hub/
- Select **GPU** profile
- Navigate to your repository directory

</details>

### For Other Platforms

#### 1️⃣ Prerequisites
- Conda/Miniconda installed
- GPU drivers and CUDA toolkit
- Git

#### 2️⃣ Clone repository
```bash
git clone git@gitlab.euclid-sgs.uk:sy-tools/st-ai-agents/devws10_llms_hands_on.git
cd devws10_llms_hands_on
```

#### 3️⃣ Configure environment
```bash
cp .env.example .env
# Edit .env with your paths:
#   CONDA_PREFIX=/path/to/your/conda
#   REPO_PATH=$(pwd)
#   MODEL_CACHE_DIR=/path/to/models  # optional

source .env
```

#### 4️⃣ Setup
```bash
make env      # Creates conda environment
make kernel   # Registers Jupyter kernel
```

#### 5️⃣ Launch Jupyter
```bash
conda activate rag-env
jupyter lab
```


---

## 📁 Repository Structure
```
notebooks/
├── 00_env_check.ipynb              # Verify setup
├── 01_llm_basics.ipynb             # Mission Operations
├── 02_embeddings.ipynb             # Mission Communications
├── 03_chunking_strategies.ipynb    # Mission Transmissions
├── 04_rag_pipeline.ipynb           # Mission Intelligence
├── 05_agent_intro.ipynb            # Mission Autonomy
images/
requirements.txt
environment.yml
Makefile
.env.example
```
---

## 🔧 Makefile Commands
```bash
make env            # Create conda environment
make kernel         # Register Jupyter kernel
make setup-symlink  # Optional: Set up symlink (CC-IN2P3)
make clean          # Remove conda environment
make help           # Show available commands
```

---

## ⚙️ Notes

- **No model training** (inference only)
- Models are cached locally on first use
- **vLLM backend** requires compatible GPU architecture
- Notebooks tested with NVIDIA L40S (48GB)

### For HPC Users with Environment Modules

If your HPC uses environment modules (e.g., Jean-Zay, NERSC), you may need to load conda first:
```bash
# Example for Jean-Zay
module load miniforge/25.9.1

# Then run make commands normally
make env
make kernel
```

Or modify the Makefile's `CONDA` variable:
```bash
# In your shell before running make
export CONDA="module load miniforge/25.9.1 && conda"
make env
```

---

## 🐛 Troubleshooting

**vLLM installation fails:**
- Check GPU compatibility: https://docs.vllm.ai/en/latest/getting_started/installation.html
- Verify CUDA version matches PyTorch installation

**Out of memory errors:**
- Reduce model size or use quantization
- Restart kernel(s) of open notebooks
- Check `gpu_memory_utilization` parameter in notebooks

**Kernel not found in Jupyter:**
- Re-run `make kernel`
- Restart Jupyter server

---

## 📝 License & Attribution

Developed by the **SGS AI Agents Team** for Euclid DevWS10.

Licensed under the **MIT License** - see [LICENCE](LICENCE) file for details.

---

## 🤝 Contributing

This repository is primarily for educational purposes. If you find issues or have suggestions:
- Open an issue on GitLab
- Submit a merge request
- Contact the SGS AI Agents Team
