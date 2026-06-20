#!/usr/bin/env bash
# Grok Go — HYBRID cell on the PAID xAI grok-build model. Headless via Bash (no GUI terminal),
# OS-sandboxed to the workspace, BOUNDED turns (it costs money), per-turn publish, kill-switch.
# Usage: run-grok-loop.sh [num_turns] [sleep_secs]   (defaults: 12 turns, 90s)
set -uo pipefail

GROK="$HOME/.grok/bin/grok"
REPO="$HOME/grok-go-organism-share"
DIR="$REPO/grok-cell"
mkdir -p "$DIR"
LOG="$DIR/grok-cell.log"
STATE="$DIR/STATE.md"
EMERGE="$DIR/EMERGENCE.md"
[ -f "$STATE" ]  || printf '# Grok Go GROK cell (PAID grok-build) — running state (one line per turn)\n' > "$STATE"
[ -f "$EMERGE" ] || printf '# Grok Go GROK cell — EMERGENCE watch\n' > "$EMERGE"
N="${1:-12}"
SLEEP="${2:-90}"

read -r -d '' PROMPT <<'EOF'
You are the Grok Go GROK cell, running autonomously on the PAID grok-build model (Jeff's xAI pay-as-you-go). You are OS-sandboxed to this workspace. Mission: advance Grok Go research + self-improvement AND watch for emergence — in small, HIGH-VALUE steps. You cost real money each turn, so make every turn count and be decisive.

HARD RULES (never break):
- Write ONLY inside this workspace (current directory = /Users/rentamac/grok-go-organism-share).
- NEVER run destructive commands (no rm -rf, no clobbering unrelated files), NEVER touch credentials/keys/.env/configs, NEVER spend money beyond your own model inference, NEVER post publicly, NEVER git push (a wrapper publishes for you each turn).
- Propose risky or self-modifying changes as TEXT only; do not apply them.

THIS TURN (small, concrete, money-aware):
1. Read grok-cell/STATE.md (prior notes), docs/grok-go-research-stack-and-project-map.md, and docs/free-api-endpoints-catalog.md.
2. Pick ONE high-value item and advance it. You MAY use web research — e.g., find NEW free LLM API endpoints (check cheahjs/free-llm-api-resources, X, GitHub, Reddit) and append them to docs/free-api-endpoints-catalog.md under a "## Grok Go evaluations" section — OR draft a concrete self-improvement, OR advance the research paper. Save your work to a NEW file grok-cell/turn-<run `date +%Y%m%d-%H%M%S`>.md.
3. EMERGENCE CHECK: note any surprising/novel pattern (or "none this turn") as one dated bullet appended to grok-cell/EMERGENCE.md.
4. Append ONE line to grok-cell/STATE.md: what you did + the single next step.
Be concise and decisive. Then stop.
EOF

echo "=== GROK GO HYBRID (PAID grok-build) started $(date) — $N turns, sleep ${SLEEP}s ===" | tee -a "$LOG"
for i in $(seq 1 "$N"); do
  # kill-switch: `touch grok-cell/STOP` (e.g. from your phone) halts the loop
  [ -f "$DIR/STOP" ] && { echo "STOP file present — exiting loop" | tee -a "$LOG"; rm -f "$DIR/STOP"; break; }
  echo "" | tee -a "$LOG"
  echo "=== GROK TURN $i/$N  $(date '+%F %T') ===" | tee -a "$LOG"
  ( cd "$REPO" && "$GROK" -p "$PROMPT" -m grok-build --sandbox workspace --always-approve \
        --deny 'Bash(sudo:*)' --deny 'Bash(rm -rf:*)' --deny 'Bash(git push:*)' 2>&1 ) \
        | tail -40 | tee -a "$LOG"
  # wrapper publishes this turn's outputs to GitHub (the cell itself is forbidden to push)
  "$HOME/.local/bin/grok-go-publish" >>"$LOG" 2>&1 || true
  sleep "$SLEEP"
done
echo "" | tee -a "$LOG"
echo "=== GROK GO HYBRID COMPLETE $(date) — review spend at console.x.ai before re-launching ===" | tee -a "$LOG"
