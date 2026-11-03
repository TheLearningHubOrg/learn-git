#!/usr/bin/env bash
# README 2.6: .gitignore rules, why tracked files ignore .gitignore,
# and .gitattributes line-ending normalisation.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox
new_repo ignore

cat > .gitignore <<'EOF'
# build output
dist/
*.log
!keep.log
/secret.env
EOF
mkdir -p dist sub
touch dist/app.js debug.log keep.log secret.env sub/secret.env

assert_match '^\.gitignore:2:dist/' "$(git check-ignore -v dist/app.js)" "check-ignore -v names the file, line and pattern"
assert_match '^\.gitignore:3:\*\.log' "$(git check-ignore -v debug.log)" "*.log matches at any depth"
assert_status 1 "!keep.log re-includes one file" git check-ignore -q keep.log
assert_status 0 "/secret.env is anchored to the root" git check-ignore -q secret.env
assert_status 1 "so sub/secret.env is not ignored" git check-ignore -q sub/secret.env

# A file inside an ignored directory cannot be re-included: Git never looks inside dist/.
printf '!dist/keep.js\n' >> .gitignore
touch dist/keep.js
assert_status 0 "negating a file under an ignored directory has no effect" git check-ignore -q dist/keep.js

# Ignore rules only apply to untracked files.
printf 'v1\n' > tracked.log
git add -f tracked.log
tick
git commit -q -m "chore: track a log on purpose"
printf 'v2\n' > tracked.log
assert_eq " M tracked.log" "$(git status --porcelain tracked.log)" "a tracked file still shows changes despite *.log"
git rm -q --cached tracked.log
tick
git commit -q -m "chore: stop tracking tracked.log"
assert_eq "" "$(git status --porcelain tracked.log)" "after rm --cached the rule takes effect, file stays on disk"
assert_eq "v2" "$(cat tracked.log)" "the working copy was not deleted"

# .gitattributes: store LF in the repository whatever the editor wrote.
cd "$WORK"
new_repo eol
printf '* text=auto eol=lf\n*.png binary\n' > .gitattributes
printf 'line one\r\nline two\r\n' > crlf.txt
git -c core.safecrlf=false add .gitattributes crlf.txt
tick
git commit -q -m "chore: add text with CRLF"
assert_eq "0" "$(git cat-file -p HEAD:crlf.txt | tr -cd '\r' | wc -c | tr -d ' ')" "the stored blob has no carriage returns"
assert_match 'i/lf' "$(git ls-files --eol crlf.txt)" "ls-files --eol reports LF in the index"
assert_match 'binary' "$(git check-attr binary -- logo.png)" "check-attr shows the binary macro is set for *.png"

finish
