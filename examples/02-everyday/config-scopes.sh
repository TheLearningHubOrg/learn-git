#!/usr/bin/env bash
# README 1.3: configuration scopes, precedence, and conditional includes.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/../lib/assert.sh"
source "$here/../lib/git-sandbox.sh"
sandbox

git config --global user.email "personal@example.com"
git config --global pull.ff only
new_repo work-repo

# Local (.git/config) beats global (~/.gitconfig) for the same key.
git config user.email "work@example.com"
assert_eq "work@example.com" "$(git config user.email)" "local scope wins over global"
assert_eq "personal@example.com" "$(git config --global user.email)" "global value is untouched"
assert_match '^local' "$(git config --show-scope --get user.email)" "--show-scope names the winning scope"
assert_match 'file:\.git/config' "$(git config --show-origin --get user.email)" "--show-origin names the file"

# Multi-valued view: --get-all lists every scope's value in precedence order (last wins).
assert_eq "2" "$(git config --get-all --show-scope user.email | wc -l | tr -d ' ')" "both scopes define the key"

# Command-line -c beats every file.
assert_eq "cli@example.com" "$(git -c user.email=cli@example.com config user.email)" "-c overrides all scopes"

# Conditional include: every repo under ~/work/ picks up the work identity.
cd "$WORK"
mkdir -p "$HOME/work"
printf '[user]\n\temail = me@company.example\n' > "$HOME/.gitconfig-work"
# shellcheck disable=SC2088  # the tilde is for Git to expand, not the shell
git config --global "includeIf.gitdir:~/work/.path" "~/.gitconfig-work"
git init -q -b main "$HOME/work/service"
git init -q -b main "$WORK/hobby"
assert_eq "me@company.example" "$(git -C "$HOME/work/service" config user.email)" "includeIf applies inside ~/work/"
assert_eq "personal@example.com" "$(git -C "$WORK/hobby" config user.email)" "and not elsewhere"

# Unset removes a key from one scope only.
git config --global --unset pull.ff
assert_status 1 "an unset key makes git config exit 1" git config --global pull.ff

finish
