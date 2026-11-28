# Digital Organism v2 — The ATP Engine, Hermes Multi-Agent Stack & `crosscoin-open-bench`

> **Research & Engineering Architecture Note — Not Financial Advice.**
> All market results documented here and in [`crosscoin-open-bench`](https://github.com/jw83252014-creator/crosscoin-open-bench) are strictly **paper** (historical/recorded tape) or **shadow** (live order-book feed with simulated fills, no real orders sent). Past results do not predict future performance. Never connect autonomous loops to live capital without hard risk limits, circuit breakers, and explicit human approval.

---

## 1. Intellectual Lineage (Operational Biology -> Living Code)

Six months ago, `grok-go-organism` started as a simple proof-of-concept loop (`Terminal -> Log -> Watcher -> Prompt -> Terminal`) guided by a durable markdown **Genome**.

Version 2 evolves that single loop into a **multi-cell, self-auditing Digital Organism** inspired by four converging fields:

1. **Operational Biology** — Inspired by Dr. Garry Nolan's (`@GarryPNolan`) framing of biological systems on Lex Fridman (`@lexfridman`) as structured, self-regulating, information-processing machinery rather than black-box magic.
2. **Basal Cognition & Multi-Scale Collective Intelligence** — Inspired by Dr. Michael Levin's (`@drmichaellevin`) work on cognitive light cones and morphogenetic agent collectives: specialized cells operating locally while navigating toward a shared homeostatic target state.
3. **Autonomic Agent Nervous System** — Built on [Nous Research's Hermes Agent](https://github.com/NousResearch/hermes-agent) (`@NousResearch`) running differentiated agent profiles (Radar, AutoResearch, Knowledge Miner, Harness Architect, Auditor) over shared telemetry.
4. **Local-First Models & Autoresearch Loops** — Inspired by `@sudoingX`'s local-LLM engineering and Andrej Karpathy's (`@karpathy`) `autoresearch` paradigm: fast, falsifiable, hypothesis-driven loops where code and weights co-evolve under strict out-of-sample (OOS) verification.

---

## 2. The ATP Metabolic Loop

Every living organism needs a metabolic engine (**ATP**) to fund its own compute, memory consolidation, and evolution.

```text
Human Intuition (Microstructure & Regime Hypotheses)
        │
        ▼
Local Autonomic Node (Apple Silicon M6 · MLX Qwen3.5-9B LoRA · Hermes Agents)
  • 24/7 zero-API-cost shadow observation & live L2 order-book logging
  • 6-shift daily curriculum (Radar, AutoResearch, Vault Mining, Harness Audit, REM Curation)
        │
        ▼
Cloud GPU Compute Tier (Google Colab Pro+ · NVIDIA L4 24 GB / H100 80 GB)
  • Stage-1 Tabular Calibration (LightGBM / Dual-Head GBDT, walk-forward Brier)
  • Stage-2 BF16 LoRA Weight Sprints (REM-sleep memory -> MLX adapter weights)
  • Stage-3 Vectorized Evolutionary Genome Sweeps (10,000+ genomes, strict 60/40 OOS)
        │
        ▼
Strict Verification Gate (n >= 30 OOS · Alpha Decay Audit · Red-Team Scrub)
        │
        ▼
crosscoin-open-bench (Public Studies, Reproducible Scripts & Red Results)
```

**Core Invariant:** No evolutionary mutation or GPU pass is ever auto-promoted to live execution. Every candidate must survive chronological OOS holdout (`n >= 30`), rolling alpha-decay checks, and explicit human review.

---

## 3. Combining `crosscoin-open-bench` with the Digital Organism

[`crosscoin-open-bench`](https://github.com/jw83252014-creator/crosscoin-open-bench) serves as the organism's public quantitative laboratory for 5-minute and 15-minute prediction markets (`Polymarket` and `Kalshi`), enforcing strict **`paper` / `shadow` / `real`** honesty and publishing **red results** alongside green ones.

### Highlighted Organism Study — Regime-Clustered Exit Discovery (`ADAPTIVE_CLUSTER_LOCK80_BELL`)

*Hypothesis (human-originated, machine-audited):* In 15-minute binary crypto markets, late reversals from `>=82¢` to `$0` are not independent coin flips — they cluster in time (`~3.5×` baseline: `34.9%` dump probability immediately after a prior dump vs `9.8%` in clean-hold regimes). Holding to `$1.00` settlement (`BELL`) during clean-hold regimes while snapping to an `80¢` profit lock (`LOCK80`) only during active dump clusters should outperform fixed profit-capping (`LOCK82`) without suffering Pure Bell's drawdown tail.

| Benchmark | Result | Label |
|---|---|---|
| Untouched 40% chronological OOS holdout (`n = 262`) — **Lag-1 Adaptive Cluster (`LOCK80` ↔ `BELL`)** | **`+2,217¢/sh`** (`+8.46¢/sh` avg) | `paper` (recorded L2 tape) |
| Same untouched OOS holdout (`n = 262`) — Pure `BELL` | `+1,857¢/sh` (`+7.09¢/sh` avg) | `paper` (recorded L2 tape) |
| Same untouched OOS holdout (`n = 262`) — Dual-Head GBDT Meta-Model | `+1,397¢/sh` (`+5.33¢/sh` avg) | `paper` (recorded L2 tape) |
| Same untouched OOS holdout (`n = 262`) — Fixed `LOCK82` Control | `+1,047¢/sh` (`+4.00¢/sh` avg — Adaptive is **`2.1×`**) | `paper` (recorded L2 tape) |
| Alpha Decay across chronological tertiles (`3 × 218` trades) | Fixed `LOCK82`: `+9.28¢ -> +7.30¢ -> +4.01¢` (decaying) · Adaptive Cluster: `+1.82¢ -> +1.84¢ -> +8.85¢` (strengthening) | `paper` (recorded L2 tape) |
| Forward Live-L2 Shadow (`n = 63` identical live windows) — **`ADAPTIVE_CLUSTER_LOCK80_BELL`** | `37W–26L` (`58.7%` WR), **`+148¢/sh`** (`+$26.07` at flat `$10` eq) | `shadow` (live L2 feed, simulated fills) |
| Forward Live-L2 Shadow (`n = 63` same live windows) — `CONTROL_FIXED_LOCK82` | `39W–24L` (`61.9%` WR), **`-354¢/sh`** (`-$61.59` at flat `$10` eq — **`+502¢/sh` gap**) | `shadow` (live L2 feed, simulated fills) |
| Stage-1 Causal LightGBM v2 Calibration (`140` trees, lag-1 `recent_dump_82`) | **OOS Brier `0.20690`** vs `0.22013` market baseline (`-0.01323` Brier edge) | `paper` (walk-forward OOS) |

### Published Red Results & Killed Hypotheses (from `crosscoin-open-bench`)

Publishing what dies is half of operational biology:
- **CrossCoin Canary naive laggard (`n = 207`):** `47.8%` WR, `-11.3¢/sh` — **red result**.
- **Pre-round passive maker bids (`n = 166`):** `38.8%` filled WR (`-10.20¢/sh`) vs `74.1%` runaway WR — severe adverse selection, **killed**.
- **Static unfiltered `TP69` (`n = 297`):** `71.4%` WR but `-6.06¢/sh` payoff asymmetry — **red result**.
- **Non-Big-3 `XRP 5m` control (`n = 45`):** `-225¢` (`TP14`) / `-228¢` (`TP20`) — **red result**.

---

## 4. Compute Architecture & GPU Evolution Passes

### A. Local Always-On Node (Apple Silicon M6 · 16 GB Unified Memory)
- **Inference Server:** `mlx_lm.server` serving locally-adapted `Qwen3.5-9B` (4-bit MLX) with hot-swapped LoRA adapters converted bit-exact (`256/256` keys verified) from Cloud BF16 training runs, calibrated via direct A/B scale sweeps (`scale=1.6`).
- **Hermes Multi-Agent Stack:** Differentiated Hermes profiles running 6 scheduled daily shifts:
  1. Pre-market & regime radar
  2. GitHub & scientific literature radar
  3. Karpathy-style falsifiable autoresearch loop
  4. Local knowledge-vault cross-link mining
  5. Harness architect & ethical red-team audit
  6. Nightly REM-sleep evolution curator (consolidating verified OOS deltas into scrubbed JSONL training packs)
- **Shadow Telemetry Bus:** Detached, read-only L2 shadow daemons logging real-time order-book quotes, fill-survival checks, and live-vs-shadow drift.

### B. Cloud GPU Acceleration Tier (Google Colab Pro+ · NVIDIA L4 24 GB & NVIDIA H100 80 GB)

The organism bursts heavy training and evolutionary search onto **Google Colab Pro+ (NVIDIA L4 & H100)** via reproducible, versioned passes:

| Pass | Hardware Tier | Objective | Verification Gate |
|---|---|---|---|
| **Sprint #8 ("Kung Fu" LoRA v5 + LGBM v2)** *(Completed)* | Colab NVIDIA L4 24 GB | Train Stage-1 causal LightGBM (`recent_dump_82`) + Stage-2 BF16 `Qwen3.5-9B` LoRA (`710` examples: domain knowledge + reasoning traces) -> bit-exact MLX export | OOS Brier `0.20690 < 0.22013` market; `256/256` weight keys verified; A/B scale sweep (`1.6`) |
| **Alpha Discovery Pass #1** *(Completed)* | Local M6 (`0.17s` vectorized) + Colab L4/H100 notebook staged | Sweep `10,000` regime/exit genomes + Dual-Head GBDT + rolling tertile Alpha Decay audit on recorded L2 tape | Strict 60/40 chronological OOS (`n = 262`); `ADAPTIVE_CLUSTER` `+2,217¢/sh` vs `LOCK82` `+1,047¢/sh` |
| **Alpha Discovery Pass #2 (Queued)** | Colab NVIDIA H100 80 GB | Test two new visual-microstructure hypotheses: (1) Intra-candle path efficiency (smooth directional drift vs `50/50` chop hover), (2) Regime-conditioned `±20¢` fair-value dislocations + Brownian `Phi(z_rem)` exit surfaces | Strict walk-forward OOS (`n >= 30`), queue-cleared `+1¢` trade-through fill realism, zero leakage |
| **Sprint #9 (Queued)** | Colab NVIDIA H100 80 GB | Token-ratio-balanced BF16 LoRA v6 (`>=70%` concise domain/OOS tokens, capped reasoning traces) + local-model A/B evaluation (`Qwen3.5-9B` vs `gemma-4-12B-it-4bit`) | Verbatim recall + zero-hallucination abstention benchmark before MLX deployment |

### C. Next Hardware Horizon — Dedicated Local Supercompute
Moving the H100-class LoRA sprints and continuous multi-thousand-genome evolutionary passes onto dedicated local supercompute eliminates cloud session ceilings so the Hermes organism can breathe, train, and audit continuously 24/7.

---

## 5. Safety & Scientific Discipline

1. **Strict Label Separation:** Every metric carries `paper`, `shadow`, or `real` plus explicit sample size `n`.
2. **Zero Silent Promotion:** Evolutionary scripts write candidate genomes and audit reports only; live execution requires explicit human sign-off.
3. **Hard Circuit Breakers:** Consecutive-loss locks, manual mute switches, and read-only display telemetry bridges prevent runaway loops.
4. **Automated Secret Scrubbing:** All public research updates and nightly REM-sleep JSONL deltas are scrubbed for tokens, keys, emails, account IDs, and private infrastructure addresses prior to storage or commit.
