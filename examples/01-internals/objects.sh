#!/usr/bin/env bash
# README 1.4 and 1.5: blobs, trees and commits are content-addressed objects.
# Builds a commit with plumbing only and recomputes every hash by hand.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox
new_repo objects

# A blob hash is SHA-1 over "blob <size>\0<content>". Filename and mode are not part of it.
printf 'hello\n' > greeting.txt
blob="$(git hash-object -w greeting.txt)"
manual="$(printf 'blob 6\0hello\n' | sha1sum | cut -d' ' -f1)"
assert_eq "ce013625030ba8dba906f756967f9e9ca394464a" "$blob" "blob id of 'hello\\n' is the same on every machine"
assert_eq "$blob" "$manual" "git hash-object equals sha1('blob 6\\0hello\\n')"
assert_eq "blob" "$(git cat-file -t "$blob")" "cat-file -t reports the type"
assert_eq "6" "$(git cat-file -s "$blob")" "cat-file -s reports the size in bytes"

# Same content under another name is the same object: Git stores it once.
cp greeting.txt copy.txt
assert_eq "$blob" "$(git hash-object copy.txt)" "identical content gives an identical blob"

# A tree maps names and modes to object ids. Build one from the index.
git update-index --add greeting.txt copy.txt
tree="$(git write-tree)"
assert_eq "tree" "$(git cat-file -t "$tree")" "write-tree stores a tree object"
assert_eq "2" "$(git ls-tree "$tree" | grep -c "$blob")" "both tree entries point at the one blob"
assert_match '^100644 blob ' "$(git ls-tree "$tree" | head -n1)" "regular files have mode 100644"

# A commit points at one tree and zero or more parents.
tick
c1="$(echo 'chore: first snapshot' | git commit-tree "$tree")"
assert_eq "commit" "$(git cat-file -t "$c1")" "commit-tree stores a commit object"
assert_eq "0" "$(git cat-file -p "$c1" | grep -c '^parent ' || true)" "a root commit has no parent line"

# Recompute the commit id from its raw bytes: the header makes it tamper-evident.
size="$(git cat-file -s "$c1")"
recomputed="$( { printf 'commit %s\0' "$size"; git cat-file commit "$c1"; } | sha1sum | cut -d' ' -f1)"
assert_eq "$c1" "$recomputed" "commit id is sha1('commit <size>\\0' + body)"

# A second commit with a parent. Moving the branch is a separate, explicit step.
printf 'hello again\n' > greeting.txt
git update-index greeting.txt
tick
c2="$(echo 'feat: second snapshot' | git commit-tree "$(git write-tree)" -p "$c1")"
assert_eq "$c1" "$(git rev-parse "$c2^")" "the parent of c2 is c1"
assert_status 1 "no branch exists until a ref is written" git rev-parse --verify -q refs/heads/main
git update-ref refs/heads/main "$c2"
assert_eq "2" "$(git rev-list --count main)" "after update-ref, main has two commits"

# Annotated tags are objects too; lightweight tags are only refs.
git tag lightweight "$c1"
tick
git tag -a v1.0.0 -m "first release" "$c2"
assert_eq "commit" "$(git cat-file -t lightweight)" "a lightweight tag resolves straight to the commit"
assert_eq "tag" "$(git cat-file -t v1.0.0)" "an annotated tag is its own object"
assert_eq "$c2" "$(git rev-parse 'v1.0.0^{commit}')" "peeling the tag reaches the commit"

# The object store is plain files under .git/objects (until they are packed).
assert_eq "true" "$([[ -f .git/objects/${blob:0:2}/${blob:2} ]] && echo true || echo false)" "loose object lives at objects/ce/0136..."
git gc -q
assert_eq "$blob" "$(git rev-parse "$c1:greeting.txt")" "after gc the object is packed but still addressable"

finish
