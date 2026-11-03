#!/usr/bin/env bash
# README 2.3 and 2.4: partial staging with add -p, and the diff family.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox
new_repo staging

seq 1 20 > numbers.txt
tick
git add numbers.txt
git commit -q -m "chore: add numbers"

# Two edits far apart become two hunks.
sed -i -e 's/^2$/two/' -e 's/^19$/nineteen/' numbers.txt
assert_eq "2" "$(git diff -U1 | grep -c '^@@')" "two separate hunks with one line of context"

# Answer y to the first hunk and n to the second, as you would interactively.
printf 'y\nn\n' | git add -p numbers.txt >/dev/null
assert_match 'two' "$(git diff --staged)" "the first hunk is staged"
assert_match 'nineteen' "$(git diff)" "the second hunk stays unstaged"
assert_eq "MM numbers.txt" "$(git status --porcelain)" "the same file is both staged and modified"

# Unstage without losing the edit.
git restore --staged numbers.txt
assert_eq " M numbers.txt" "$(git status --porcelain)" "restore --staged empties the index entry, keeps the file"

# --stat and --numstat summarise; --word-diff shows changes inside a line.
git add numbers.txt
assert_match '1 file changed, 2 insertions\(\+\), 2 deletions\(-\)' "$(git diff --staged --stat)" "--stat counts lines"
printf 'the quick brown fox\n' > sentence.txt
git add sentence.txt
tick
git commit -q -m "docs: add sentence"
printf 'the quick red fox\n' > sentence.txt
assert_match '\[-brown-\]\{\+red\+\}' "$(git diff --word-diff)" "--word-diff marks the changed word"

# Deleting a file in the working tree is a change like any other: add -A stages it.
rm numbers.txt
assert_eq " D numbers.txt" "$(git status --porcelain numbers.txt)" "before add: the deletion is unstaged"
git add -A
assert_eq "D  numbers.txt" "$(git status --porcelain numbers.txt)" "add -A stages the deletion"
assert_eq "M  sentence.txt" "$(git status --porcelain sentence.txt)" "and the modified file in the same step"

finish
