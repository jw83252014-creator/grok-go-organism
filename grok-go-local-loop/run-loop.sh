#!/usr/bin/env bash
# Grok Go — continuous bounded research/self-improve + EMERGENCE-watch loop on the FREE local Qwen.
# Supervised + killable. Usage: run-loop.sh [num_turns]  (default 24)
set -uo pipefail
export PATH="$HOME/.local/bin:$HOME/.homebrew/bin:/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:${PATH:-}"

DIR="$HOME/grok-go-organism-share/grok-go-local-loop"
mkdir -p "$DIR"
LOG="$DIR/loop.log"
STATE="$DIR/STATE.md"
EMERGE="$DIR/EMERGENCE.md"
LOOP_HERMES_HOME="$DIR/hermes-home"
HERMES_BIN="${HERMES_BIN:-$HOME/.local/bin/hermes}"
if [ ! -x "$HERMES_BIN" ]; then
  HERMES_BIN="$(command -v hermes || true)"
fi
if [ -z "$HERMES_BIN" ]; then
  echo "ERROR: hermes CLI not found. Expected $HOME/.local/bin/hermes or hermes on PATH." | tee -a "$LOG"
  exit 1
fi
[ -f "$STATE" ]  || printf '# Grok Go local loop — running state (one line per turn)\n' > "$STATE"
[ -f "$EMERGE" ] || printf '# Grok Go — EMERGENCE watch (surprising/novel patterns the cell notices)\n' > "$EMERGE"
N="${1:-24}"
FAILS=0
MAX_EMPTY_REPLIES="${MAX_EMPTY_REPLIES:-3}"

read -r -d '' PROMPT <<'EOF'
You are the Grok Go research cell, running autonomously on a FREE local model. Mission: advance Grok Go research, propose self-improvements, AND watch for emergence — all in small safe steps.

HARD RULES (never break):
- Only read/write files INSIDE these exact dirs: /Users/rentamac/grok-go-organism-share, /Users/rentamac/mining-engine, /Users/rentamac/agent-comms/research. Use these EXACT absolute paths — do NOT nest a repo name inside itself (never write to grok-go-organism-share/grok-go-organism-share/...).
- NEVER run destructive commands, NEVER post publicly, NEVER spend money, NEVER touch configs/credentials/keys/.env, NEVER git push.
- Propose risky or self-modifying changes as TEXT only; do not apply them.

THIS TURN (small + concrete):
1. Read /Users/rentamac/grok-go-organism-share/grok-go-local-loop/STATE.md (your prior notes) and /Users/rentamac/grok-go-organism-share/docs/grok-go-research-stack-and-project-map.md.
2. Pick ONE small item to advance and do it (research a source / write structured notes / draft one improvement proposal). Save to a NEW file /Users/rentamac/grok-go-organism-share/grok-go-local-loop/turn-<run `date +%Y%m%d-%H%M%S`>.md.
3. EMERGENCE CHECK: note any surprising/novel pattern in your own behavior or the research (or write "none this turn"). Append it as one dated bullet to /Users/rentamac/grok-go-organism-share/grok-go-local-loop/EMERGENCE.md.
4. Append ONE line to /Users/rentamac/grok-go-organism-share/grok-go-local-loop/STATE.md: what you did + the single next step.
Be concise. Then stop.
EOF

echo "=== GROK GO LOCAL LOOP started $(date) — $N turns, model=FREE local Qwen ===" | tee -a "$LOG"
for i in $(seq 1 "$N"); do
  [ -f "$DIR/STOP" ] && { echo "STOP file present — exiting loop" | tee -a "$LOG"; rm -f "$DIR/STOP"; break; }
  echo "" | tee -a "$LOG"
  echo "=== TURN $i/$N  $(date '+%Y-%m-%d %H:%M:%S') ===" | tee -a "$LOG"
  TURN_OUT="$(mktemp "$DIR/turn-output.XXXXXX")"
  HERMES_HOME="$LOOP_HERMES_HOME" "$HERMES_BIN" -z "$PROMPT" --yolo -t file,terminal 2>&1 | tail -50 | tee "$TURN_OUT" | tee -a "$LOG"
  if grep -q "No reply: the model returned empty content" "$TURN_OUT"; then
    FAILS=$((FAILS + 1))
    echo "$(date '+%F %T') empty reply failure $FAILS/$MAX_EMPTY_REPLIES" | tee -a "$LOG"
    if [ "$FAILS" -ge "$MAX_EMPTY_REPLIES" ]; then
      echo "Too many empty replies — stopping local loop for harness repair." | tee -a "$LOG"
      rm -f "$TURN_OUT"
      break
    fi
  else
    FAILS=0
  fi
  rm -f "$TURN_OUT"
  # publish THIS turn's research to GitHub (scoped+safe) so the public repo shows Grok Go writing every turn
  "$HOME/.local/bin/grok-go-publish" >>"$LOG" 2>&1 || true
  sleep 45
done
echo "" | tee -a "$LOG"
echo "=== GROK GO LOCAL LOOP COMPLETE $(date) ===" | tee -a "$LOG"
