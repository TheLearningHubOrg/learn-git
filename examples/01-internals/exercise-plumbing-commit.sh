#!/usr/bin/env bash
# Solution to the Stage 1 exercise (README 1.12): build a two-commit history,
# including a subdirectory, with plumbing commands only, then let porcelain
# commands confirm the result.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox
new_repo plumbing

# 1. Blobs for two files.
readme="$(printf '# Demo\n' | git hash-object -w --stdin)"
main_sh="$(printf 'echo hi\n' | git hash-object -w --stdin)"

# 2. A subtree "src" holding main.sh (executable), then the root tree.
src_tree="$(printf '100755 blob %s\tmain.sh\n' "$main_sh" | git mktree)"
root_tree="$(printf '100644 blob %s\tREADME.md\n040000 tree %s\tsrc\n' "$readme" "$src_tree" | git mktree)"

# 3. Two commits, the second with the first as parent.
tick
first="$(echo 'chore: initial layout' | git commit-tree "$root_tree")"
changelog="$(printf '## 1.0.0\n' | git hash-object -w --stdin)"
root_tree2="$( { git ls-tree "$root_tree"; printf '100644 blob %s\tCHANGELOG.md\n' "$changelog"; } | git mktree)"
tick
second="$(echo 'docs: add changelog' | git commit-tree "$root_tree2" -p "$first")"

# 4. Point main at it and populate the working tree.
git update-ref refs/heads/main "$second"
git reset -q --hard main

assert_eq "2" "$(git rev-list --count main)" "main has two commits"
assert_eq "echo hi" "$(cat src/main.sh)" "checkout wrote src/main.sh"
assert_eq "100755" "$(git ls-tree main src/main.sh | cut -d' ' -f1)" "main.sh is recorded as executable"
assert_eq "CHANGELOG.md" "$(git diff --name-only main~1 main)" "the second commit only adds CHANGELOG.md"
assert_eq "docs: add changelog" "$(git log -1 --format=%s)" "porcelain log reads the plumbing commit"
assert_eq "" "$(git status --porcelain)" "working tree, index and HEAD agree"

finish
