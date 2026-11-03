#!/usr/bin/env bash
# README 3.3 and 3.9: fast-forward, --no-ff, --ff-only, three-way and squash merges.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox
new_repo merges

parents() { git rev-list --parents -n1 "$1" | wc -w | awk '{print $1 - 1}'; }

commit_file app.txt "base" "feat: base"
base="$(git rev-parse HEAD)"

# Fast-forward: main has not moved, so the pointer just slides forward.
git switch -q -c ff-topic
commit_file ff.txt "ff" "feat: ff work"
git switch -q main
git merge -q ff-topic
assert_eq "$(git rev-parse ff-topic)" "$(git rev-parse main)" "fast-forward: main now equals ff-topic"
assert_eq "1" "$(parents main)" "no merge commit was created"

# --no-ff records a merge commit even when a fast-forward is possible.
git switch -q -c noff-topic
commit_file noff.txt "x" "feat: noff work"
git switch -q main
tick
git merge -q --no-ff -m "Merge branch 'noff-topic'" noff-topic
assert_eq "2" "$(parents main)" "--no-ff: the merge commit has two parents"

# Diverged history: a fast-forward is impossible.
git switch -q -c diverged "$base"
commit_file d.txt "d" "feat: diverged work"
git switch -q main
assert_status 128 "--ff-only refuses when both sides have new commits" git merge --ff-only diverged
assert_eq "$base" "$(git merge-base main diverged)" "merge-base finds the common ancestor"
tick
git merge -q -m "Merge branch 'diverged'" diverged
assert_eq "2" "$(parents main)" "three-way merge creates a commit with two parents"
assert_eq "$(git rev-parse diverged)" "$(git rev-parse main^2)" "the second parent is the merged branch tip"
assert_status 0 "diverged is now an ancestor of main" git merge-base --is-ancestor diverged main

# Squash merge: one ordinary commit, no link back to the branch.
git switch -q -c squashy
commit_file s1.txt "1" "feat: s1"
commit_file s2.txt "2" "feat: s2"
git switch -q main
git merge -q --squash squashy >/dev/null
tick
git commit -q -m "feat: squashy feature"
assert_eq "1" "$(parents main)" "a squash merge is a single-parent commit"
assert_eq "" "$(git diff main squashy --stat -- s1.txt s2.txt)" "the content matches the branch"
assert_status 1 "but Git does not see squashy as merged" git merge-base --is-ancestor squashy main
assert_status 1 "so git branch -d refuses to delete it" git branch -d squashy
assert_status 0 "branch -D is needed after a squash merge" git branch -D squashy

finish
