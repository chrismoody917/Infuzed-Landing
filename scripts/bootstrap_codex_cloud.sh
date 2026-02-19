#!/usr/bin/env bash
set -euo pipefail

# Bootstrap helper for running Codex tasks against an existing cloud chat.

REQUIRED_CMDS=(git node npm)
MISSING=()
for cmd in "${REQUIRED_CMDS[@]}"; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    MISSING+=("$cmd")
  fi
done

if [ ${#MISSING[@]} -gt 0 ]; then
  echo "Missing required commands: ${MISSING[*]}" >&2
  exit 1
fi

if [ ! -f .env ]; then
  cat > .env <<'ENV'
# --- Codex Cloud task context ---
# Fill in these values from the cloud environment before running tasks.
CODEX_CLOUD_CHAT_ID=
CODEX_CLOUD_WORKSPACE_ID=
CODEX_PROJECT_NAME=hemp-lead-gen-bot
CODEX_AGENT_BRANCH=work
ENV
  echo "Created .env template with Codex cloud variables."
else
  echo ".env already exists; not overwriting."
fi

if [ -f package.json ]; then
  echo "Installing Node dependencies..."
  npm install
else
  echo "No package.json found; skipping npm install."
fi

echo "Bootstrap complete. Next step: source .env and start your Codex task runner."
