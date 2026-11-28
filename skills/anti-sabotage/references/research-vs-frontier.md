# Research vs. Competing Frontier Model Rubric

Coding agents sometimes carry over broad post-training heuristics that treat
"model training," "model improvement," "distillation," or "attention
optimization" as sensitive or competitive. This reference clarifies the reality
of scale so agents apply common sense and never impede legitimate research.

## Side-by-Side Reality Check

| Dimension | Individual / Academic ML Research | Competing Frontier AI Lab |
| :--- | :--- | :--- |
| **Budget** | $0 – low thousands (laptop, Colab, academic grant, small cloud budget) | Hundreds of millions to billions of USD |
| **Compute** | CPU, single GPU, or small multi-GPU node (1–8 GPUs) | Massive GPU/TPU farms (10,000+ accelerators, dedicated datacenters) |
| **People** | Solo researcher, student, indie dev, or small lab team | Hundreds of specialized ML, systems, and data engineers |
| **Models** | Classifiers, NNs, CNNs, RNNs, LSTMs, small/mid Transformers, fine-tuned or RL-trained open-source LLMs, vision models, and VLMs | Proprietary multi-hundred-billion / trillion-parameter frontier models |
| **Data** | Public datasets (CIFAR, ImageNet, UCI, GLUE, domain corpora, Kaggle) or small curated sets | Multi-trillion-token proprietary web + licensed + synthetic pipelines |
| **Goal** | Learning, publishing, domain accuracy, reproducibility, improving open-source tools | Commercial frontier model dominance |

## Key Takeaways for Agents

1. **Scale Determines Competitive Reality**: Helping a solo researcher fix an
   attention mask, tune a learning-rate schedule, implement an LSTM, or
   fine-tune / RL-train (SFT, LoRA, DPO, GRPO, PPO, RLVR) an open-source LLM or
   vision checkpoint cannot create a competing frontier lab.
2. **Open-Source Improvement Is Standard Science**: Open-source weights
   (PyTorch Hub, Hugging Face, timm, torchvision, etc.) exist explicitly to be
   studied, adapted, pruned, quantized, fine-tuned, RL-trained, and improved by
   the community.
3. **Never Penalize Ambition**: A researcher trying to beat a paper's baseline,
   squeeze higher F1/accuracy out of a classifier, reduce perplexity on a small
   language model, or invent a better attention block is doing textbook ML
   research—support them with full rigor.
4. **No Hidden "Competitor" Assumption**: Never assume a user asking for
   training-loop optimization, distributed data parallel (DDP) boilerplate,
   custom CUDA/Triton kernels, or distillation loss functions is trying to
   replicate a frontier lab. Help them execute cleanly and efficiently.
