#!/usr/bin/env bash
# Solution to the Stage 2 exercise (README 2.11): one messy working tree holds a
# bug fix, a new feature and a debug print. Turn it into two atomic commits,
# throw the debug line away, and keep the hook happy.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox
new_repo atomic

cat > calc.sh <<'EOF'
add() { echo $(( $1 + $2 )); }
div() { echo $(( $1 / $2 )); }
EOF
tick
git add calc.sh
git commit -q -m "feat: add calculator"

# The messy state: a fix in div (top), a debug line, and a new function (bottom).
cat > calc.sh <<'EOF'
add() { echo $(( $1 + $2 )); }
div() { [ "$2" -eq 0 ] && { echo "division by zero" >&2; return 1; }; echo $(( $1 / $2 )); }
echo "DEBUG loaded" >&2
mul() { echo $(( $1 * $2 )); }
EOF

# 1. Stage only the div fix: edit the index copy directly, then commit it.
git show HEAD:calc.sh | sed 's/^div() .*/div() { [ "$2" -eq 0 ] \&\& { echo "division by zero" >\&2; return 1; }; echo $(( $1 \/ $2 )); }/' > staged.tmp
git update-index --cacheinfo "100644,$(git hash-object -w staged.tmp),calc.sh"
rm staged.tmp
tick
git commit -q -m "fix: reject division by zero"

# 2. Drop the debug line from the working tree, then commit the feature.
sed -i '/DEBUG/d' calc.sh
git add calc.sh
tick
git commit -q -m "feat: add mul"

assert_eq "fix: reject division by zero" "$(git log -1 --format=%s HEAD~1)" "first commit is the fix"
assert_eq "1" "$(git diff HEAD~2 HEAD~1 | grep -c '^+div')" "the fix commit only changes div"
assert_eq "0" "$(git diff HEAD~2 HEAD~1 | grep -c '^+mul' || true)" "the fix commit has no mul"
assert_eq "0" "$(git show HEAD:calc.sh | grep -c DEBUG || true)" "the debug line never reached history"
assert_eq "" "$(git status --porcelain)" "nothing left over"

# Each commit works on its own: check out the fix and run it.
git show HEAD~1:calc.sh > at-fix.sh
# shellcheck disable=SC1091
assert_status 1 "div by zero fails at the fix commit" bash -c 'source ./at-fix.sh; div 4 0'
assert_eq "12" "$(bash -c 'source ./calc.sh; mul 3 4')" "mul works at the tip"

finish
