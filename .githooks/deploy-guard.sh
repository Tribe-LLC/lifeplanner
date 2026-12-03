#!/bin/sh
# Tribe rule (playbook/git-rules): deploy only what is on GitHub main, so live always equals main.
# npm repos run this automatically before `npm run deploy` (predeploy). Elsewhere: sh .githooks/deploy-guard.sh && <deploy command>
fail() { echo "deploy-guard: STOP. $1"; exit 1; }
br=$(git branch --show-current)
[ "$br" = main ] || fail "You are on '$br'. Deploy only from main: merge the branch on GitHub, then git checkout main && git pull --rebase."
[ -z "$(git status --porcelain)" ] || { git status --short | head -15; fail "Uncommitted or untracked files (above). Commit and push them first, or add them to .gitignore."; }
git fetch -q origin main 2>/dev/null || fail "Cannot reach GitHub to check main."
[ "$(git rev-parse HEAD)" = "$(git rev-parse origin/main)" ] || fail "Your main differs from GitHub main. Run git pull --rebase, then git push, then deploy."
echo "deploy-guard: OK. Deploying $(git rev-parse --short HEAD), the same commit as GitHub main."
