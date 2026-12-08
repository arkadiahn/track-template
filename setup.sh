#!/usr/bin/env bash
# Run once after cloning your repo:  bash setup.sh
# Turns on the commit check, which refuses commits that don't name a ticket.
set -e
git config core.hooksPath .githooks
chmod +x .githooks/commit-msg
echo "Done: every commit now needs a ticket number, e.g. 'Add kubeconfig (#3)'."
