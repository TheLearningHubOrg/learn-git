#!/usr/bin/env bash
# README 1.6 and 1.7: branches, HEAD and detached HEAD are just refs.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox
# Force the classic "files" backend so the on-disk layout below is predictable.
git init -q -b main --ref-format=files refs-demo
cd refs-demo

commit_file app.txt "v1" "feat: v1"
c1="$(git rev-parse HEAD)"

# HEAD is a symbolic ref: it names a branch, the branch names a commit.
assert_eq "ref: refs/heads/main" "$(cat .git/HEAD)" ".git/HEAD holds a pointer to a branch"
assert_eq "refs/heads/main" "$(git symbolic-ref HEAD)" "symbolic-ref reads it without touching files"
assert_eq "$c1" "$(cat .git/refs/heads/main)" "a loose branch ref is one line: the commit id"

# Creating a branch writes one small file; no files are copied.
git branch feature
assert_eq "$c1" "$(git rev-parse feature)" "a new branch points at the current commit"

# Committing on a branch moves only that branch.
git switch -q feature
commit_file app.txt "v2" "feat: v2"
assert_eq "$c1" "$(git rev-parse main)" "main did not move"
assert_eq "$(git rev-parse HEAD)" "$(git rev-parse feature)" "feature moved with HEAD"

# Detached HEAD: HEAD holds a commit id instead of a branch name.
git switch -q --detach "$c1"
assert_eq "$c1" "$(cat .git/HEAD)" "detached HEAD stores the raw id"
assert_status 1 "symbolic-ref -q exits 1 while detached" git symbolic-ref -q HEAD
commit_file app.txt "experiment" "test: throwaway experiment"
orphan="$(git rev-parse HEAD)"
git switch -q main
assert_eq "" "$(git branch --contains "$orphan" 2>/dev/null)" "after switching away no branch contains the experiment"

# The reflog still remembers it, so it can be rescued.
assert_eq "$orphan" "$(git rev-parse 'HEAD@{1}')" "HEAD@{1} is where HEAD was before the switch"
git branch rescued "$orphan"
assert_eq "$orphan" "$(git rev-parse rescued)" "a new branch makes the experiment reachable again"

# Refs can be packed into one file. Never read ref files directly in scripts.
git pack-refs --all
assert_eq "false" "$([[ -f .git/refs/heads/feature ]] && echo true || echo false)" "after pack-refs the loose file is gone"
assert_match "refs/heads/feature" "$(cat .git/packed-refs)" "the ref moved into packed-refs"
assert_eq "$(git rev-parse feature)" "$(git for-each-ref --format='%(objectname)' refs/heads/feature)" "for-each-ref and rev-parse still agree"

# Relative revisions walk parents.
assert_eq "$c1" "$(git rev-parse feature~1)" "feature~1 is the first parent"
assert_eq "$c1" "$(git rev-parse 'feature^')" "feature^ is the same as feature~1"

finish
