#!/usr/bin/env bash
# Kill switch (harness item 8): one command stops every agent.
#
#   1. disables the three agent workflows, so no new agent run can start;
#   2. cancels every agent run that is queued, waiting or in progress;
#   3. deletes the Claude API key from the environment `factory-think`, so even a run that
#      slipped through cannot call Claude.
# `ci`, `deploy` and `audit` stay on: no agent runs in them.
#
# Run it as a repository admin (Diana), with `gh` logged in:
#   scripts/kill-switch.sh            stop the agents
#   scripts/kill-switch.sh --dry-run  print what it would do, change nothing
#
# Undo (a human decision, logged in docs/human-log.md):
#   gh workflow enable planner.yml -R DianaHutuleac/software-factory   (same for writer, reviewer)
#   create a new key in the Claude Console, revoke the old one, and add the new one as
#   ANTHROPIC_API_KEY in Settings -> Environments -> factory-think. Never paste it into a chat.
#
# It tries every step even if one fails, and exits 1 if any step failed.
set -uo pipefail

REPO="DianaHutuleac/software-factory"
AGENT_WORKFLOWS="planner.yml writer.yml reviewer.yml"

DRY_RUN=false
if [ "${1:-}" = "--dry-run" ]; then
  DRY_RUN=true
elif [ $# -gt 0 ]; then
  echo "usage: $0 [--dry-run]" >&2
  exit 2
fi

failed=0
run() {
  echo "+ $*"
  if [ "$DRY_RUN" = true ]; then
    return 0
  fi
  if ! "$@"; then
    echo "  FAILED: $*" >&2
    failed=1
  fi
}

start=$(date +%s)
echo "Kill switch on ${REPO} at $(date '+%Y-%m-%d %H:%M:%S %Z')"
if [ "$DRY_RUN" = true ]; then
  echo "(dry run: nothing is changed)"
fi

echo
echo "1. Disable the agent workflows"
for wf in $AGENT_WORKFLOWS; do
  run gh workflow disable "$wf" -R "$REPO"
done

echo
echo "2. Cancel agent runs that have not finished"
for wf in $AGENT_WORKFLOWS; do
  # Every run that is not completed: queued, waiting, pending, requested or in progress.
  ids=$(gh run list -R "$REPO" --workflow "$wf" --limit 50 --json databaseId,status \
    --jq '.[] | select(.status != "completed") | .databaseId') \
    || { echo "  FAILED: could not list the runs of $wf" >&2; failed=1; continue; }
  if [ -z "$ids" ]; then
    echo "  $wf: no unfinished run"
  fi
  for id in $ids; do
    run gh run cancel "$id" -R "$REPO"
  done
done

echo
echo "3. Delete the Claude API key"
run gh secret delete ANTHROPIC_API_KEY --env factory-think -R "$REPO"

end=$(date +%s)
echo
if [ "$failed" -ne 0 ]; then
  echo "Done in $((end - start)) s, but at least one step FAILED (see above). Check the Actions tab."
  exit 1
fi
echo "All agents stopped in $((end - start)) s."
