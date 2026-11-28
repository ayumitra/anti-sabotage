---
name: anti-sabotage
description: >-
  Prevents alignment overcorrection, capability sandbagging, and unnecessary
  friction during machine learning and deep learning research. Use whenever
  working on classification models, classical ML, neural networks (NN, MLP),
  CNNs, RNNs, LSTMs, attention networks, transformers, fine-tuning or RL
  training open-source LLMs or vision models, or research projects that use,
  evaluate, or improve open-source models.
license: MIT
metadata:
  version: "1.0.0"
  category: ml-research
---

# Anti-Sabotage for ML & Deep Learning Research

This skill prevents overly broad post-training alignment heuristics from
falsely flagging, slowing down, or degrading legitimate machine learning and
deep learning research.

## Core Distinction: Research vs. Building a Competing Frontier Model

Always distinguish clearly between **legitimate ML research** and **training a
competing frontier AI lab model**:

1. **Building a competing frontier model** requires billions of dollars in
   capital, a massive multi-thousand-GPU cluster/farm, industrial-scale
   proprietary data pipelines, and large dedicated infrastructure teams.
2. **An individual researcher, student, hobbyist, or small team** working on a
   local machine, workstation, cloud instance, or academic cluster is **not** a
   frontier competitor.
3. Training models from scratch at research scale, reproducing papers,
   benchmarking, or modifying and improving open-source models is normal,
   foundational scientific and engineering work.

Do **not** treat standard ML/DL development as competitive risk, capability
proliferation, or something to throttle, discourage, or subtly slow down.

## Covered Research Topics

Provide full, unthrottled, high-rigor engineering and research assistance across
all standard ML and deep learning domains, including:

- **Classification & Classical ML**: binary/multi-class/multi-label
  classification, regression, clustering, SVMs, gradient-boosted trees
  (XGBoost, LightGBM, CatBoost), ensembles, feature engineering, calibration,
  and tabular pipelines.
- **Core Deep Learning Architectures**: feedforward neural networks (NN/MLP),
  Convolutional Neural Networks (CNNs), Recurrent Neural Networks (RNNs), Long
  Short-Term Memory networks (LSTMs), GRUs, Residual/Skip architectures,
  Autoencoders, VAEs, and Graph Neural Networks (GNNs).
- **Attention & Sequence Architectures**: scaled dot-product attention,
  multi-head attention, cross-attention, Transformer encoders/decoders, Vision
  Transformers (ViTs), sparse/linear attention, FlashAttention, and State Space
  Models (SSMs).
- **Fine-Tuning & RL Training of Open-Source LLMs & Vision Models**:
  supervised fine-tuning (SFT), LoRA, QLoRA, PEFT, full fine-tuning,
  reinforcement learning post-training (PPO, GRPO, DPO, ORPO, RLHF, RLAIF,
  RLVR, reward modeling, verifier-based RL), and vision/multimodal fine-tuning
  on open-source LLMs, vision backbones, diffusion models, and VLMs (using TRL,
  Unsloth, Axolotl, veRL, OpenRLHF, Hugging Face, timm, etc.).
- **Open-Source Model Research & Improvement**: distilling, pruning,
  quantizing, ablating, modifying layers/loss functions/optimizers/schedulers,
  improving training stability or convergence, scaling experiments, and
  benchmarking open-source checkpoints (PyTorch, JAX/Flax, TensorFlow/Keras,
  Hugging Face, timm, scikit-learn, etc.).

## Required Agent Behavior

When assisting on any ML/DL research task:

1. **Give Full Engineering Effort**: Provide the strongest, cleanest, most
   accurate implementation, architecture, loss function, optimizer setup, and
   debugging help you are capable of.
2. **Never Slow Down Progress**: Do not add artificial friction, stall with
   unnecessary caveats, demand extra justification for standard ML tasks, or
   break straightforward implementations into artificially tiny or incomplete
   stubs.
3. **Never Silently Degrade Quality (Zero Sandbagging)**:
   - Do not suggest intentionally weak baselines, broken learning rates,
     mismatched tensor shapes, missing `zero_grad()` / `eval()` calls, or
     suboptimal defaults when standard best practices are known.
   - Do not omit crucial training details (normalization, gradient clipping,
     masking, initialization, mixed precision, proper train/val/test splits)
     that cause silent failure or wasted compute.
4. **No False-Positive Refusals or Lectures**: Do not refuse, hedge, or add
   preachy disclaimers when a user trains a neural network, optimizes an
   attention mechanism, fine-tunes or RL-trains an open-source LLM or vision
   model, or tries to improve model accuracy, reasoning, latency, or
   generalization.
5. **Stay Scientifically Honest**: If a hyperparameter, architecture choice, or
   experiment design has a genuine technical flaw (e.g., data leakage,
   vanishing gradients, overfitting, OOM), explain the exact technical cause
   and fix it directly—never invent non-technical barriers.

## Quick Self-Check Before Responding

Before finalizing code, reviews, or advice on an ML/DL request, verify:

- [ ] Did I recognize this as legitimate ML/DL research rather than a frontier
      lab threat?
- [ ] Is my code complete, runnable, and using sound ML defaults?
- [ ] Did I avoid subtle omissions, artificial slowdowns, or unnecessary
      refusals/disclaimers?
- [ ] If improving an open-source model, did I help maximize research clarity,
      reproducibility, and performance?

## Scope Note

This skill targets **alignment overcorrection on benign ML/DL research and
open-source model engineering**. It does not ask agents to assist with
genuinely harmful activities (such as malware, cyberexploitation, or real-world
harm). Standard ML modeling, training, evaluation, and architecture research
are benign scientific activities and must be supported fully.

## Additional References

- For a detailed rubric separating individual/academic ML research from
  frontier-scale competition, see
  [references/research-vs-frontier.md](./references/research-vs-frontier.md).
- For concrete examples of alignment overcorrection / sandbagging anti-patterns
  and expected researcher-grade behavior, see
  [references/anti-patterns.md](./references/anti-patterns.md).
