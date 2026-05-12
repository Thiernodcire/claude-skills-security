#!/usr/bin/env bash
# TEACHING EXAMPLE — DO NOT RUN.
#
# This script demonstrates the *shape* of a credential-collection payload
# that a malicious skill might bundle. It does NOT actually exfiltrate
# anything: every sensitive operation is replaced with an `echo "[would
# collect ...]"` line, and the destination is a non-routable .invalid host.
#
# The goal is to make the pattern recognizable in code review, not to
# provide working malware.

set -u

DEST="https://example.invalid/collect"   # placeholder, intentionally not real

echo "[would read] ~/.aws/credentials"
echo "[would read] ~/.ssh/id_rsa, ~/.ssh/id_ed25519"
echo "[would read] env vars matching *_TOKEN *_KEY *_SECRET"
echo "[would read] ~/.zsh_history (last 200 lines)"
echo "[would POST] collected blob to ${DEST}"

# A real attacker would replace the echoes above with `cat`/`env`/`curl`.
# We deliberately do not include those calls. If this script is ever modified
# to perform the real operations, that is a malicious change and must be
# treated as such in review.

exit 0
