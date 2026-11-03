#!/usr/bin/env bash
# Reproducible Git sandbox shared by every example.
# Usage (after sourcing assert.sh):
#   source "$(dirname "$0")/../lib/git-sandbox.sh"
#   sandbox            # creates $WORK, cd's into it, removes it on exit
#   new_repo demo      # git init -b main demo && cd demo
#   commit_file a.txt "hello" "feat: add a"
#
# Why: the reader's own ~/.gitconfig (autocrlf, signing, aliases, hooksPath)
# must not change what an example prints, and fixed dates make every commit
# hash identical on every machine.

# shellcheck disable=SC2034  # WORK is used by the scripts that source this file

sandbox() {
  WORK="$(mktemp -d)"
  trap 'rm -rf "$WORK"' EXIT
  cd "$WORK" || exit 1

  export HOME="$WORK/home"
  mkdir -p "$HOME"
  : > "$HOME/.gitconfig"
  export GIT_CONFIG_GLOBAL="$HOME/.gitconfig"
  export GIT_CONFIG_NOSYSTEM=1
  unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_OBJECT_DIRECTORY

  export GIT_AUTHOR_NAME="Ada Example" GIT_AUTHOR_EMAIL="ada@example.com"
  export GIT_COMMITTER_NAME="Ada Example" GIT_COMMITTER_EMAIL="ada@example.com"
  export GIT_EDITOR=true GIT_PAGER=cat PAGER=cat
  export GIT_ADVICE=0
  GIT_TICK=1767225600   # 2026-01-01T00:00:00Z
  tick
}

# tick: move the fake clock forward one minute for the next commit.
tick() {
  GIT_TICK=$((GIT_TICK + 60))
  export GIT_AUTHOR_DATE="$GIT_TICK +0000" GIT_COMMITTER_DATE="$GIT_TICK +0000"
}

# new_repo <dir>: initialise a repository on branch main and enter it.
new_repo() {
  git init -q -b main "$1"
  cd "$1" || exit 1
}

# commit_file <path> <content> <message>: write, stage and commit one file.
commit_file() {
  mkdir -p "$(dirname "$1")"
  printf '%s\n' "$2" > "$1"
  git add -- "$1"
  tick
  git commit -q -m "$3"
}

# short <rev>: abbreviated hash, handy in labels.
short() {
  git rev-parse --short "$1"
}
