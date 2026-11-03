#!/usr/bin/env bash
# README 1.5: SHA-1 and SHA-256 repositories, and why ids differ between them.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox

git init -q -b main sha1-repo
git init -q -b main --object-format=sha256 sha256-repo

assert_eq "sha1" "$(git -C sha1-repo rev-parse --show-object-format)" "default object format is still sha1"
assert_eq "sha256" "$(git -C sha256-repo rev-parse --show-object-format)" "--object-format=sha256 is chosen at init time"

printf 'hello\n' > hello.txt
id1="$(git -C sha1-repo hash-object ../hello.txt)"
id256="$(git -C sha256-repo hash-object ../hello.txt)"
assert_eq "40" "${#id1}" "SHA-1 ids are 40 hex characters"
assert_eq "64" "${#id256}" "SHA-256 ids are 64 hex characters"
assert_eq "$(printf 'blob 6\0hello\n' | sha256sum | cut -d' ' -f1)" "$id256" "the header format is the same, only the hash function changes"

# The format is stored in the repository config as an extension.
assert_eq "sha256" "$(git -C sha256-repo config extensions.objectFormat)" "extensions.objectFormat records the choice"

# Integrity check: fsck re-hashes objects and reports corruption.
cd sha1-repo
commit_file a.txt "data" "chore: add a"
assert_status 0 "fsck passes on a healthy repository" git fsck --full --strict

finish
