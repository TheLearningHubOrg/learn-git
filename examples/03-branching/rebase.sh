#!/usr/bin/env bash
# README 3.6: rebase replays commits, creating new ids with the same patches.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox
new_repo rebase

commit_file base.txt "base" "chore: base"
git switch -q -c feature
commit_file f1.txt "f1" "feat: f1"
commit_file f2.txt "f2" "feat: f2"
git switch -q main
commit_file m1.txt "m1" "fix: m1"

old_tip="$(git rev-parse feature)"
old_patch="$(git show feature | git patch-id --stable | cut -d' ' -f1)"

git switch -q feature
git rebase -q main
assert_eq "$(git rev-parse main)" "$(git rev-parse feature~2)" "feature now sits on top of main"
assert_eq "false" "$([[ "$old_tip" == "$(git rev-parse feature)" ]] && echo true || echo false)" "the tip has a new commit id"
assert_eq "$old_patch" "$(git show feature | git patch-id --stable | cut -d' ' -f1)" "but the same patch-id: same change, new parent"
assert_eq "$old_tip" "$(git rev-parse ORIG_HEAD)" "ORIG_HEAD remembers the pre-rebase tip"
assert_eq "$old_tip" "$(git rev-parse 'feature@{1}')" "and so does the branch reflog"
assert_eq "4" "$(git rev-list --count --first-parent feature)" "history is linear: no merge commit"

# --onto: move only the commits after <upstream> onto a new base.
git switch -q -c sub-feature
commit_file s1.txt "s1" "feat: s1 builds on f2"
git switch -q main
git rebase -q --onto main feature sub-feature
assert_eq "$(git rev-parse main)" "$(git rev-parse sub-feature~1)" "--onto transplanted s1 straight onto main"
sub_tree="$(git ls-tree -r --name-only sub-feature)"
assert_eq "false" "$(grep -qx f1.txt <<< "$sub_tree" && echo true || echo false)" "f1 and f2 were left behind"

# Rewriting a branch someone else already has: their copy stops being an ancestor.
git clone -q . ../teammate
shared="$(git -C ../teammate rev-parse origin/feature)"
git switch -q feature
tick
git commit -q --amend -m "feat: f2 (reworded)"
assert_status 1 "the teammate's tip is no longer an ancestor of feature" git merge-base --is-ancestor "$shared" feature
assert_eq "1 1" "$(git rev-list --left-right --count "$shared"...feature | tr '	' ' ')" "one commit on each side: a push now needs --force-with-lease"

finish
