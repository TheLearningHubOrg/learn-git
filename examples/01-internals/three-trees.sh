#!/usr/bin/env bash
# README 1.8: the working tree, the index and HEAD hold three separate versions.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox
new_repo trees

commit_file config.txt "port=3000" "chore: add config"
assert_eq "" "$(git status --porcelain)" "clean: all three trees agree"

# Stage one version, then keep editing: three different contents now exist.
printf 'port=8080\n' > config.txt
git add config.txt
printf 'port=9090\n' > config.txt

assert_eq "MM config.txt" "$(git status --porcelain)" "XY = MM: staged change (X) and unstaged change (Y)"
assert_eq "port=3000" "$(git show HEAD:config.txt)" "HEAD still has the committed version"
assert_eq "port=8080" "$(git show :config.txt)" "the index (:path) has the staged version"
assert_eq "port=9090" "$(cat config.txt)" "the working tree has the latest edit"

# The index stores blob ids, so a staged file already exists as an object.
staged_blob="$(git ls-files -s config.txt | cut -d' ' -f2)"
assert_eq "$(printf 'port=8080\n' | git hash-object --stdin)" "$staged_blob" "git add wrote the blob before any commit"

# diff compares working tree to index; diff --staged compares index to HEAD.
assert_match '\+port=9090' "$(git diff)" "git diff shows working tree vs index"
assert_match '\+port=8080' "$(git diff --staged)" "git diff --staged shows index vs HEAD"
assert_match '\+port=9090' "$(git diff HEAD)" "git diff HEAD skips the index entirely"

# Committing records the index, not the working tree.
tick
git commit -q -m "chore: use port 8080"
assert_eq "port=8080" "$(git show HEAD:config.txt)" "the commit captured the staged 8080"
assert_eq " M config.txt" "$(git status --porcelain)" "the 9090 edit is still only in the working tree"

# Untracked files exist only in the working tree.
printf 'scratch\n' > notes.txt
assert_match '\?\? notes.txt' "$(git status --porcelain)" "untracked files show as ??"

finish
