#!/bin/bash
set -euo pipefail

# Only run automatic setup in Claude Code on the web (remote) sessions.
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"

# Install npm dependencies. `npm install` (not `npm ci`) is used so the
# container's cached state can be reused across sessions and re-runs stay fast.
npm install
