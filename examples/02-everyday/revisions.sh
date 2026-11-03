#!/usr/bin/env bash
# README 2.7: revision syntax (~, ^, ^2), ranges (.. and ...) and log formats.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox
new_repo revs

commit_file a.txt "a" "feat: A"
commit_file b.txt "b" "feat: B"
git switch -q -c topic
commit_file t1.txt "t1" "feat: T1"
commit_file t2.txt "t2" "feat: T2"
git switch -q main
commit_file c.txt "c" "feat: C"
tick
git merge -q --no-ff -m "Merge branch 'topic'" topic

subject() { git log -1 --format=%s "$1"; }

# ~n follows first parents n times; ^n picks the n-th parent of one commit.
assert_eq "feat: C" "$(subject 'HEAD^1')" "HEAD^1 is the first parent (the branch you were on)"
assert_eq "feat: T2" "$(subject 'HEAD^2')" "HEAD^2 is the second parent (the merged branch)"
assert_eq "feat: B" "$(subject 'HEAD~2')" "HEAD~2 walks first parents twice"
assert_eq "feat: T1" "$(subject 'HEAD^2~1')" "operators chain: second parent, then one back"

# A..B: commits reachable from B but not from A.
assert_eq "2" "$(git rev-list --count main~1..topic)" "main~1..topic lists the two topic commits"
assert_eq "1" "$(git rev-list --count topic..main~1)" "topic..main~1 lists only C"
# A...B: symmetric difference, commits on either side but not both.
assert_eq "3" "$(git rev-list --count main~1...topic)" "main~1...topic lists C, T1 and T2"
assert_eq "$(git rev-parse main~2)" "$(git merge-base main~1 topic)" "the merge base is B"

# Log filtering and formatting.
assert_eq "6" "$(git rev-list --count HEAD)" "six commits including the merge"
assert_eq "5" "$(git rev-list --count --no-merges HEAD)" "--no-merges drops the merge commit"
assert_eq "4" "$(git rev-list --count --first-parent HEAD)" "--first-parent follows main only"
assert_eq "feat: T1" "$(git log --format=%s -- t1.txt)" "a pathspec limits log to commits touching it"
assert_eq "Ada Example <ada@example.com>" "$(git log -1 --format='%an <%ae>')" "--format placeholders"
assert_match '^\*   [0-9a-f]{7} Merge' "$(git log --graph --oneline | head -n1)" "--graph draws the merge"

finish
