#!/usr/bin/env bash
# Conventional Commits validator, usable as a commit-msg hook.
#
#   As a hook:   git config core.hooksPath .githooks
#                printf '#!/bin/sh\nexec bash examples/02-everyday/bin/conventional-commit.sh "$1"\n' > .githooks/commit-msg
#   Standalone:  bash conventional-commit.sh <file-with-message>
#
# Exit 0 when the header is valid, 1 otherwise. Errors go to stderr.
# Prints "breaking" on stdout for a breaking change (`!` or a BREAKING CHANGE footer),
# which a release script can use to decide on a major version bump.
set -euo pipefail

readonly TYPES="feat fix docs style refactor perf test build ci chore revert"
readonly MAX_HEADER=72

msg_file="${1:?usage: conventional-commit.sh <commit-message-file>}"

# Drop comment lines (the editor template) and find the first real line.
header="$(grep -v '^#' "$msg_file" | sed -n '/[^[:space:]]/{p;q;}')"

if [[ -z "$header" ]]; then
  echo "commit-msg: empty commit message" >&2
  exit 1
fi

# Messages Git writes itself, and autosquash markers, are allowed through.
if [[ "$header" =~ ^(Merge|Revert\ \"|fixup!\ |squash!\ |amend!\ ) ]]; then
  exit 0
fi

pattern='^([a-z]+)(\(([a-z0-9._/-]+)\))?(!)?: (.+)$'
if [[ ! "$header" =~ $pattern ]]; then
  echo "commit-msg: header must look like 'type(scope)!: description'" >&2
  echo "commit-msg: got: $header" >&2
  exit 1
fi

type="${BASH_REMATCH[1]}"
bang="${BASH_REMATCH[4]}"
description="${BASH_REMATCH[5]}"
errors=0

if [[ " $TYPES " != *" $type "* ]]; then
  echo "commit-msg: unknown type '$type' (allowed: $TYPES)" >&2
  errors=1
fi
if (( ${#header} > MAX_HEADER )); then
  echo "commit-msg: header is ${#header} characters, limit is $MAX_HEADER" >&2
  errors=1
fi
if [[ "$description" == *. ]]; then
  echo "commit-msg: description must not end with a period" >&2
  errors=1
fi
if [[ "$description" =~ ^[A-Z][a-z] ]]; then
  echo "commit-msg: start the description with a lower-case letter" >&2
  errors=1
fi

(( errors == 0 )) || exit 1

if [[ -n "$bang" ]] || grep -q '^BREAKING[ -]CHANGE: ' "$msg_file"; then
  echo "breaking"
fi
exit 0
