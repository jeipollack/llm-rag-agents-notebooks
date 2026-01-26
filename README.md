# DevWS10_LLMs_Hands_On

Welcome to the **SGS AI Agents Team – LLM Hands-On Session** repository.

This repo contains a set of beginner-friendly tutorials for building LLM-based applications
(prompting, embeddings, RAG, and agents).

The notebooks and execution environment are designed for the **CC-IN2P3 (SDC-FR)** computing platform.

You are welcome to fork this repository and adapt the notebooks for your own use.

---

## Getting started

Log in to SDC-FR and clone the repository (recommended: **Clone with HTTPS**):

```bash
git clone git@gitlab.euclid-sgs.uk:sy-tools/st-ai-agents/devws10_llms_hands_on.git
cd devws10_llms_hands_on
```

### Environment setup (recommended)
We have created a conda environment: `rag-env` containing the dependencies required for this workshop. 

We just need each participant to register the Jupyter kernel in order to be able to use the environment.

Commands are provided in a `Makefile`.

1️⃣ **Register the Jupyter kernel**

```bash
make kernel
```
You should now see a kernel named: <br>
> 🚀 RAG Workshop


2️⃣ **Start Jupyter**
Use the standard [CC-IN2P3 Jupyter launcher](https://notebook.cc.in2p3.fr/hub/)  and select the kernel above.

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
