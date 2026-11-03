#!/usr/bin/env bash
# README 3.7: interactive rebase without an editor. GIT_SEQUENCE_EDITOR edits
# the todo list; --autosquash and --update-refs do the bookkeeping.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox
new_repo irebase

commit_file base.txt "base" "chore: base"
git switch -q -c feature
commit_file user.txt "model" "feat(user): add user model"
commit_file debug.txt "debug" "chore: temporary debug output"
commit_file api.txt "controller" "feat(user): add user controller"

# 1. fixup! commits: created with --fixup, folded in by --autosquash.
printf 'model with validation\n' > user.txt
git add user.txt
tick
git commit -q --fixup=HEAD~2
assert_eq "fixup! feat(user): add user model" "$(git log -1 --format=%s)" "commit --fixup writes the marker subject"

GIT_SEQUENCE_EDITOR=: git rebase -q -i --autosquash main
assert_eq "3" "$(git rev-list --count main..feature)" "the fixup commit disappeared into its target"
assert_eq "model with validation" "$(git show feature~2:user.txt)" "and its change now lives in the model commit"

# 2. Drop a commit by editing the todo list with sed instead of a human.
GIT_SEQUENCE_EDITOR="sed -i -e '/temporary debug/s/^pick/drop/'" git rebase -q -i main
assert_eq "2" "$(git rev-list --count main..feature)" "the debug commit was dropped"
assert_status 128 "debug.txt no longer exists at the tip" git cat-file -e feature:debug.txt

# 3. Reword a commit: 'reword' stops for a message; GIT_EDITOR supplies it.
GIT_SEQUENCE_EDITOR="sed -i -e '/add user controller/s/^pick/reword/'" \
  GIT_EDITOR="sed -i -e '1s/.*/feat(user): add REST controller for users/'" \
  git rebase -q -i main >/dev/null
assert_eq "feat(user): add REST controller for users" "$(git log -1 --format=%s)" "reword changed only the message"

# 4. --update-refs keeps a stack of dependent branches together.
git switch -q -c part-1 feature~1
git switch -q -c part-2 feature
git switch -q main
commit_file hotfix.txt "fix" "fix: urgent"
git switch -q part-2
git rebase -q --update-refs main
assert_eq "$(git rev-parse main)" "$(git rev-parse part-1~1)" "part-1 moved onto the new main"
assert_eq "$(git rev-parse part-1)" "$(git rev-parse part-2~1)" "part-2 still sits on part-1"

finish
