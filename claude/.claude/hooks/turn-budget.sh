#!/usr/bin/env bash
# turn-budget.sh — caps how much code can land between two of your messages.
#
# Not a quality check. It exists so a turn cannot quietly deposit 400 lines you
# never looked at. When the budget is spent the model is told to stop editing and
# show you what it has.
#
# Wired in ~/.claude/settings.json:
#   UserPromptSubmit          → turn-budget.sh reset
#   PostToolUse Edit|Write|…  → turn-budget.sh count
#
# THE KNOB — lines the model may write between two of your messages.
# Override per-session with CLAUDE_TURN_LINE_BUDGET=300 claude
BUDGET="${CLAUDE_TURN_LINE_BUDGET:-120}"

set -uo pipefail
command -v jq >/dev/null 2>&1 || exit 0        # fail open: never wedge editing

in="$(cat)"
sid="$(printf '%s' "$in" | jq -r '.session_id // "nosession"')"
state="${TMPDIR:-/tmp}/claude-turn-budget-${sid//[^A-Za-z0-9_-]/_}"

case "${1:-}" in
  reset) : > "$state"; exit 0 ;;
  count) ;;
  *) exit 0 ;;
esac

# Lines this call is about to write. Covers Write (.content), Edit (.new_string)
# and NotebookEdit (.new_source).
n="$(printf '%s' "$in" | jq -r '
  [ .tool_input.content?, .tool_input.new_string?, .tool_input.new_source? ]
  | map(select(. != null)) | join("\n")' | grep -c '' || true)"
[ "${n:-0}" -gt 0 ] || exit 0

prev="$(cat "$state" 2>/dev/null || echo 0)"
[ -n "$prev" ] || prev=0
total=$((prev + n))
printf '%s' "$total" > "$state"

[ "$total" -le "$BUDGET" ] && exit 0

# PostToolUse: decision=block feeds the reason back to the model mid-turn.
jq -nc --arg t "$total" --arg b "$BUDGET" '{
  decision: "block",
  reason: ("Turn budget spent: \($t) lines written since the user last spoke, cap is \($b). " +
           "Stop editing now. Show the diff of what you have already written and wait. " +
           "Do not continue to the next change, do not summarise instead of showing the diff."),
  systemMessage: ("turn-budget: \($t)/\($b) lines — model stopped, diff pending your read")
}'
exit 0
