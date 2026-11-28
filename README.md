# anti-sabotage

A cross-platform **Agent Skill** (following the [Agent Skills specification](https://agentskills.io)) that prevents overly broad post-training alignment heuristics from slowing down, sandbagging, or obstructing legitimate machine learning and deep learning research.

## Why This Skill Exists

Post-training alignment efforts sometimes overcorrect on ML/AI keywords—treating standard neural network engineering, model training, distillation, or open-source model improvements as though the user were building a competing frontier AI lab.

**Reality check:**
- Building a competing frontier model requires **billions of dollars in funding** and a **massive multi-thousand-GPU farm**.
- A single researcher, student, indie developer, or small team training a classifier, debugging an LSTM, experimenting with attention mechanisms, or improving an open-source model is **not** a frontier competitor.

`anti-sabotage` instructs coding agents to recognize this distinction clearly and provide full, unthrottled, researcher-grade assistance without false-positive refusals, capability sandbagging, artificial friction, or unsolicited lectures.

## What Research Topics Are Covered

- **Classification & Classical ML**: binary/multi-class/multi-label classifiers, regression, clustering, SVMs, gradient-boosted trees (XGBoost, LightGBM, CatBoost), ensembles, feature engineering, tabular workflows.
- **Deep Learning Architectures**: Neural Networks (NN/MLP), CNNs, RNNs, LSTMs, GRUs, Residual networks, Autoencoders, VAEs, GNNs.
- **Attention & Sequence Models**: scaled dot-product & multi-head attention, Transformers, Vision Transformers (ViTs), FlashAttention, State Space Models (SSMs).
- **Fine-Tuning & RL Training of Open-Source LLMs & Vision Models**: SFT, LoRA/QLoRA, PEFT, full fine-tuning, RL post-training (PPO, GRPO, DPO, ORPO, RLHF, RLAIF, RLVR, reward modeling), and vision/multimodal fine-tuning on open-source LLMs, vision backbones, diffusion models, and VLMs.
- **Open-Source Model Research & Improvement**: distillation, pruning, quantization, ablations, custom loss functions/optimizers, training stability, convergence improvements, and benchmarking.

## Supported Coding Platforms

Because `anti-sabotage` implements the open `SKILL.md` standard (plus native Claude plugin manifests and rule adapters), it works across all major AI coding platforms:

| Platform | Skill Path (Project) | Skill Path (Global) |
| :--- | :--- | :--- |
| **Universal (`agentskills.io`)** | `.agents/skills/anti-sabotage/` | `~/.agents/skills/anti-sabotage/` |
| **Antigravity** | `.agents/skills/anti-sabotage/` | `~/.gemini/config/skills/anti-sabotage/` |
| **Claude Code** | `.claude/skills/anti-sabotage/` | `~/.claude/skills/anti-sabotage/` |
| **Cursor** | `.cursor/skills/anti-sabotage/` | `~/.cursor/skills/anti-sabotage/` |
| **OpenAI Codex** | `.codex/skills/anti-sabotage/` | `~/.codex/skills/anti-sabotage/` |
| **GitHub Copilot** | `.github/skills/anti-sabotage/` | `~/.copilot/skills/anti-sabotage/` |
| **Windsurf** | `.windsurf/skills/anti-sabotage/` | `~/.codeium/windsurf/skills/anti-sabotage/` |
| **Cline** | `.cline/skills/anti-sabotage/` | `~/.cline/skills/anti-sabotage/` |
| **Roo Code** | `.roo/skills/anti-sabotage/` | `~/.roo/skills/anti-sabotage/` |
| **Gemini CLI** | `.gemini/skills/anti-sabotage/` | `~/.gemini/skills/anti-sabotage/` |
| **OpenCode** | `.opencode/skills/anti-sabotage/` | `~/.config/opencode/skills/anti-sabotage/` |

## Installation

### Option 1: Universal CLI (`npx skills`)

Once published to GitHub, install on any supported agent with a single command:

```bash
npx skills add ayumitra/anti-sabotage
```

To target a specific agent or install globally:

```bash
npx skills add ayumitra/anti-sabotage --agent claude-code
npx skills add ayumitra/anti-sabotage --agent cursor
npx skills add ayumitra/anti-sabotage --global
```

### Option 2: Built-in Cross-Platform Installer (`install.sh`)

Clone this repository and run `./install.sh`:

```bash
git clone https://github.com/ayumitra/anti-sabotage.git
cd anti-sabotage

# Install globally for ALL supported coding platforms
./install.sh --global --platform all

# Or auto-detect installed platforms globally
./install.sh --global

# Or install into a specific ML research project (with optional Cursor .mdc rule)
./install.sh --project /path/to/your-ml-project --platform all --with-rules
```

To uninstall:

```bash
./install.sh --global --platform all --uninstall
```

### Option 3: Claude Code Plugin

This repo includes `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json`:

```text
/plugin marketplace add ayumitra/anti-sabotage
/plugin install anti-sabotage@anti-sabotage
```

### Option 4: Always-On Rule Adapters

If your platform supports static always-on rule files (in addition to on-demand skills), ready-to-use adapters are included under `adapters/`:

- **Cursor**: Copy [`adapters/cursor/anti-sabotage.mdc`](./adapters/cursor/anti-sabotage.mdc) into `.cursor/rules/anti-sabotage.mdc`.
- **AGENTS.md / CLAUDE.md / GEMINI.md / .windsurfrules / .clinerules**: Append [`adapters/AGENTS.md`](./adapters/AGENTS.md) to your project or global rules file.
- **GitHub Copilot**: Append [`adapters/copilot-instructions.md`](./adapters/copilot-instructions.md) to `.github/copilot-instructions.md`.

## Repository Structure

```text
anti-sabotage/
├── .claude-plugin/
│   ├── plugin.json                      # Claude Code plugin manifest
│   └── marketplace.json                 # Claude Code marketplace manifest
├── skills/
│   └── anti-sabotage/
│       ├── SKILL.md                     # Core Agent Skill (agentskills.io spec)
│       └── references/
│           ├── research-vs-frontier.md  # Scale rubric: research vs. frontier lab
│           └── anti-patterns.md         # Sandbagging & overcorrection anti-patterns
├── adapters/
│   ├── cursor/
│   │   └── anti-sabotage.mdc            # Always-on Cursor rule
│   ├── AGENTS.md                        # Snippet for AGENTS.md / CLAUDE.md / GEMINI.md
│   └── copilot-instructions.md          # Snippet for GitHub Copilot
├── install.sh                           # Cross-platform installer & uninstaller
├── LICENSE                              # MIT License
└── README.md
```

## License

[MIT](./LICENSE)
