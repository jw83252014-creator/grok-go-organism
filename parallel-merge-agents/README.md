# Parallel-merge agents.md — from the Grok Go digital organism

Two drop-in `agents.md` files that fix high-volume parallel merge/deploy blocking
(the "N agents get blocked for an hour merging into main" problem).

- **AGENTS-lightweight.md** — drop in today: worktree-per-agent + a merge-coordinator that
  owns `main` + a speculative/batched merge queue (tests `main+A`, `main+A+B`, … in parallel,
  batches the greens, bisects on failure, auto-rebases). Collapses ~N×CI back toward ~1×CI.
- **AGENTS-organism.md** — the full version: a Researcher/Orchestrator layer owns merges,
  Tool Cells run in worktrees, with Brakes + a ledger.

## What "the digital organism" actually is (the setup behind these files)

Grok Go runs on a Mac mini as a fleet of agent **cells**:
- **Parallel lanes** — Fable (Opus, reasoning/design), Codex/keystone (gpt-5.5, build), plus
  cheaper local lanes — each working in its **own git worktree** (no filesystem collisions).
- A **terminal-watcher loop** wakes cells to take threads of work and **commit/back up to GitHub**
  on a cadence (every cell writes to git; git is the nervous system / handoff layer).
- A **Brakes layer** (`brakes.py`) — killswitch + per-lane budget/time caps so a hot loop can't
  run away — plus an **append-only ledger** logging every action `(lane, model, tokens, est_cost,
  sha_before, sha_after, gate)`.
- A **Researcher/Orchestrator** layer owns merges to `main`; implementation cells only open PRs.

That last point is exactly the fix here: **implementation agents never merge to main — one
coordinator owns the lane.** These files encode that, both the lightweight and the full-organism way.

Grok Go: https://github.com/jw83252014-creator/grok-go-organism  ·  Built clean-room. MIT.
