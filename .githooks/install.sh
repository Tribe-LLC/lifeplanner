#!/bin/sh
# Turns the Tribe git rules on for this clone. Safe to run again. npm repos run it on npm install.
cd "$(git rev-parse --show-toplevel)" || exit 1
chmod +x .githooks/pre-push .githooks/deploy-guard.sh 2>/dev/null
git config core.hooksPath .githooks
git config pull.rebase true
git config rebase.autoStash true
git config push.autoSetupRemote true
git config fetch.prune true
echo "Tribe git rules on: pull --rebase by default, pre-push check, deploy guard."
