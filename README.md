# DevWS10_LLMs_Hands_On

Welcome to the **SGS AI Agents Team – LLM Hands-On Session** repository.

This repo contains a set of beginner-friendly tutorials for building LLM-based applications
(prompting, embeddings, RAG, and agents).

The notebooks and execution environment are designed for the **CC-IN2P3 (SDC-FR)** computing platform.

You are welcome to fork this repository and adapt the notebooks for your own use.

---

## Getting started

Log in to SDC-FR and clone the repository:

```bash
git clone git@gitlab.euclid-sgs.uk:sy-tools/st-ai-agents/devws10_llms_hands_on.git
cd devws10_llms_hands_on
```

### Environment setup (recommended)
We provide a Makefile to simplify setup.

1️⃣ **Create the conda environment**

```bash
module load conda
make env
```

This will:
- Create a conda environment (`rag-env`)
- Install all required Python dependencies

2️⃣ **Register the Jupyter kernel**

```bash
make kernel
```
You should now see a kernel named: <br>
> 🚀 RAG Workshop


3️⃣ **Start Jupyter**
Use the standard CC-IN2P3 Jupyter launcher and select the kernel above.

```
notebooks/
├── 00_env_check.ipynb
├── 01_llm_basics.ipynb
├── 02_embeddings.ipynb
├── 03_rag_pipeline.ipynb
├── 04_agent_intro.ipynb
images/
requirements.txt
Makefile
```

**Notes**
- No model training is performed (inference only)
- GPU access depends on the Jupyter platform configuration
- Models are loaded from a shared directory when available
  
---
