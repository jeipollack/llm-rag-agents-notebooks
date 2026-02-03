# DevWS10_LLMs_Hands_On

Welcome to the **SGS AI Agents Team – LLM Hands-On Session** repository.

This repo contains a set of beginner-friendly tutorials for building LLM-based applications
(**prompting**, **embeddings**, **chunking**, **RAG**, and **agents**).

The notebooks and execution environment are designed for the **CC-IN2P3 (SDC-FR)** computing platform.

You are welcome to fork this repository and adapt the notebooks for your own use.

---

## Getting started

First, check your email 📧 to retreive your CC-IN2P3 (SDC-FR) login credentials (i.e. your login name and password).

### 1️⃣ SSH into CC-IN2P3
Use these credentials to `ssh` into CC-IN2P3 (SDC-FR)3, for example: 

```bash
ssh -o PubkeyAuthentication=no eucliddev1234@cca.in2p3.fr
```
ℹ️ Replace eucliddev1234 with your actual login name.

### 2️⃣ Clone the tutorial repository

From your $HOME directory:

```bash
cd /sps/training/$USER
git clone https://gitlab.euclid-sgs.uk/sy-tools/st-ai-agents/devws10_llms_hands_on.git
cd devws10_llms_hands_on
```
ℹ️ HTTPS is preferred. You will be prompted to provide your **EC GitLab login credentials** when cloning

### 3️⃣ Environment setup (recommended)
We have created a conda environment: `rag-env` <br>
containing the dependencies required for this workshop. 

Each participant is required to **register the Jupyter kernel.**

Commands are provided in a `Makefile`.

**Register the Jupyter kernel**

```bash
make kernel
```
You should see something similar to the message below: <br>
> ✅ Kernel installed in /pbs/home/e/<login_name>/.local/share/jupyter/kernels/rag-env


### 4️⃣ Start Jupyter

1. Go to the CC-IN2P3 Jupyter launcher: <br>
👉 https://notebook.cc.in2p3.fr/hub/
2. Log in with your CC-IN2P3 credentials
3. Select **GPU** (keep remaining default settings)
4. Once your Jupyter instance has started:
   - Select the kernel: 🚀 RAG Workshop
   - Click on the `training` directory
   - Navigate to `devws10_llms_hands_on`

You should see:

```
notebooks/
├── 00_env_check.ipynb
├── 01_llm_basics.ipynb
├── 02_embeddings.ipynb
├── 03_chunking_strategies.ipynb
├── 04_rag_pipeline.ipynb
├── 05_agent_intro.ipynb
images/
requirements.txt
Makefile
```

**Notes**
- No model training is performed (inference only)
- GPU access depends on the Jupyter platform configuration
- Models are loaded from a shared directory when available
  
---
