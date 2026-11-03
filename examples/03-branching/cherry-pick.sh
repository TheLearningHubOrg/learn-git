#!/usr/bin/env bash
# README 3.8: cherry-pick a fix onto a release branch, trace it with -x,
# and let git cherry spot patches that are already applied.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox
new_repo picks

commit_file app.txt "v1" "feat: v1"
git branch release/1.x
commit_file feature.txt "big" "feat: big new feature"
commit_file fix.txt "fix" "fix: null pointer in parser"
fix="$(git rev-parse HEAD)"

git switch -q release/1.x
tick
git cherry-pick -x "$fix" >/dev/null
assert_eq "fix: null pointer in parser" "$(git log -1 --format=%s)" "the subject is copied"
assert_match "\(cherry picked from commit $fix\)" "$(git log -1 --format=%b)" "-x records where it came from"
assert_status 128 "the unrelated feature did not come along" git cat-file -e HEAD:feature.txt
assert_eq "false" "$([[ "$(git rev-parse HEAD)" == "$fix" ]] && echo true || echo false)" "a cherry-pick is a new commit with a new id"

# git cherry: '-' means an equivalent patch already exists upstream, '+' means it does not.
out="$(git cherry release/1.x main)"
assert_match "\- $fix" "$out" "the fix is reported as already applied"
assert_match "\+ $(git rev-parse main~1)" "$out" "the feature is reported as missing"

# -n applies the change without committing, so several picks become one commit.
git switch -q -c combined main~2
git cherry-pick -n main~1 main >/dev/null
assert_eq "A  feature.txt|A  fix.txt" "$(git status --porcelain | tr '\n' '|' | sed 's/|$//')" "both changes are staged, nothing committed"

finish
