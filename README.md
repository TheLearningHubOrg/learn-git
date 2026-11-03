# Learn Git 🌳

<div align="center">

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Git Version](https://img.shields.io/badge/Git-2.45+-F05032.svg?logo=git&logoColor=white)](https://git-scm.com/)
[![CI](https://github.com/TheLearningHubOrg/learn-git/actions/workflows/ci.yml/badge.svg)](https://github.com/TheLearningHubOrg/learn-git/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/TheLearningHubOrg/learn-git)](https://github.com/TheLearningHubOrg/learn-git/releases)
[![Examples](https://img.shields.io/badge/Examples-Bash_5-4EAA25.svg?logo=gnubash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Conventional Commits](https://img.shields.io/badge/Conventional_Commits-1.0.0-purple.svg)](https://www.conventionalcommits.org/)

**A hands-on path from your first commit to staff-level Git: the object model, everyday workflow, history rewriting, recovery and large-repository operations.**  
Blobs, trees, commits and refs, the index, staging and Conventional Commits, merge vs rebase, conflicts and rerere, remotes and team workflows, reset/revert/reflog, bisect, hooks, worktrees, partial clones, and the interview questions that test all of it.

[Getting Started](#1-stage-1-gits-data-model-installation--configuration) • [Everyday Workflow](#2-stage-2-the-everyday-workflow-staging-committing--history) • [Branch, Merge, Rebase](#3-stage-3-branching-merging--rebasing) • [Remotes & Teams](#4-stage-4-remotes-collaboration--team-workflows) • [Undo & Recovery](#5-stage-5-undoing-changes-recovery--history-investigation) • [Scale & Automation](#6-stage-6-scale-automation--power-tools) • [Interview Prep](#7-stage-7-staff-git-engineer-interview-handbook--cheatsheet)

<br/>

<a href="https://www.buymeacoffee.com/manthanank">
  <img src="public/bmc-button.svg" alt="Buy Me A Coffee" width="180">
</a>

</div>

---

## 🗺️ 7-Stage Pedagogical Roadmap

```mermaid
flowchart LR
    S1["Stage 1: Data Model & Setup"] --> S2["Stage 2: Everyday Workflow"]
    S2 --> S3["Stage 3: Branch, Merge, Rebase"]
    S3 --> S4["Stage 4: Remotes & Teams"]
    S4 --> S5["Stage 5: Undo & Investigate"]
    S5 --> S6["Stage 6: Scale & Automation"]
    S6 --> M["Masterclasses M1-M3"]
    M --> S7["Stage 7: Staff Interview Handbook"]
```

| Stage | Focus Domain | Core Concepts & Engineering Outcomes |
| :--- | :--- | :--- |
| **Stage 1** | **Git's Data Model, Installation & Configuration** | Blob, tree, commit and tag objects; `hash-object`, `cat-file`, `write-tree`, `commit-tree`; SHA-1 vs SHA-256 (`--object-format`); refs, `HEAD`, `symbolic-ref`, detached HEAD, `packed-refs` and reftable; the working tree, index and `HEAD`; config scopes and `includeIf`; SSH keys and SSH commit signing. You can explain what any Git command does to the object store. |
| **Stage 2** | **The Everyday Workflow** | `status --porcelain` codes, `add -p`, `restore --staged`, `diff` vs `diff --staged` vs `diff HEAD`, atomic commits and Conventional Commits enforced by a `commit-msg` hook, `.gitignore` precedence and `check-ignore -v`, `.gitattributes` with `text=auto eol=lf`, revision syntax `~`, `^2`, `A..B`, `A...B`. You can produce a history a reviewer can read commit by commit. |
| **Stage 3** | **Branching, Merging & Rebasing** | Branches as movable pointers, `switch`/`restore`, fast-forward vs three-way merge and `merge-base`, the ort strategy, conflict markers with `zdiff3`, index stages 1/2/3, `rerere`, `rebase --onto`, `rebase -i --autosquash`, `--update-refs` for stacked branches, `cherry-pick -x` and `git cherry`, squash merges. You can integrate any two lines of work and keep history linear when the team wants it. |
| **Stage 4** | **Remotes, Collaboration & Team Workflows** | `remote add`/`set-url`, remote-tracking branches, `fetch` vs `pull --rebase`, `push -u` and `push.autoSetupRemote`, `--force-with-lease`, GitHub Flow, Git Flow and trunk-based development, pull request etiquette. |
| **Stage 5** | **Undoing Changes, Recovery & History Investigation** | `restore`, `reset --soft/--mixed/--hard`, `revert -m 1`, `clean -nd`, the reflog and its expiry, rescuing reset or deleted work, `log -S`/`-G`, `blame -w -C`, `bisect run`. |
| **Stage 6** | **Scale, Automation & Power Tools** | `stash push`/`pop`/`branch`, linked worktrees, shallow and partial clones, sparse-checkout, client-side and server-side hooks, `core.hooksPath`, Husky and lint-staged. |
| **Masterclasses** | **History surgery, hooks as quality gates, disaster recovery** | Splitting and reordering commits, zero-dependency secret scanning and message checks, recovering dropped stashes with `fsck`. |
| **Stage 7** | **Staff Interview Handbook** | Interview Q&As on core concepts, internals, architecture and debugging scenarios, plus a one-page cheatsheet. |

### How the examples work

Git is a command-line tool, so every example in this guide is a **Bash script** that drives the real `git` binary. Bash is the language Git's own test suite and hook samples are written in, it runs unchanged on Linux, macOS and Git Bash on Windows, and it keeps the focus on Git commands instead of a wrapper library. Each script in [`examples/`](examples/) creates a throwaway repository in a temp directory, runs the commands from the matching README section, and asserts on what Git prints. Your own `~/.gitconfig` is ignored and commit dates are fixed, so every machine produces the same commit hashes.

```bash
git clone https://github.com/TheLearningHubOrg/learn-git.git
cd learn-git
bash examples/run-all.sh                       # every example, with a pass/fail summary
bash examples/01-internals/objects.sh          # one example
docker build -t learn-git . && docker run --rm learn-git   # same suite on Alpine Linux
```

---

## 🆕 Git Versions, What's New & Migration

Git releases a new feature version (2.N.0) roughly every 12 weeks, with maintenance releases (2.N.1, 2.N.2) for bug and security fixes in between. Only the newest feature release line receives regular fixes, and security fixes are usually backported a few lines, so "current stable" is the only version worth standardising on. At the time of writing that is **Git 2.56**. The examples need **Git 2.45 or newer** and are tested on 2.49 (Alpine 3.22) and 2.56.

```bash
git --version                         # e.g. git version 2.56.0
git version --build-options           # compiled-in features, default hash and ref formats
git config --show-origin --list       # what your installation has configured
```

### V.1 Release Timeline

```mermaid
timeline
    title Git releases that change how this guide works
    section 2.23 (Aug 2019)
      switch and restore : checkout split into two focused commands
    section 2.28 (Jul 2020)
      init.defaultBranch : choose main for new repositories
    section 2.34 (Nov 2021)
      ort merge backend default : faster, fewer bogus conflicts
      SSH commit signing : sign with the key you push with
    section 2.38 (Oct 2022)
      rebase --update-refs : move stacked branches together
      scalar : large-repo defaults in one command
    section 2.45 (Apr 2024)
      reftable ref backend : binary ref storage, atomic updates
    section 2.49 to 2.52
      backfill, clone --revision : better partial clones
      stash export and import : move stashes between machines
    section 2.56 (current stable)
      git history, git repo : experimental rewrite and inspection commands
```

Smaller releases in between added features this guide also uses: `merge.conflictStyle=zdiff3` (2.35), `push.autoSetupRemote` and cone-mode sparse-checkout by default (2.37), and `git refs migrate` for switching ref backends (2.46). Git 2.50 removed the old `recursive` merge implementation; asking for `-s recursive` now runs ort.

### V.2 Compatibility Matrix

| Platform | Git it ships | `switch`/`restore` (2.23) | SSH signing (2.34) | `zdiff3` (2.35) | `--update-refs` (2.38) | reftable (2.45) | How to get current stable |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Debian 12 | 2.39 | yes | yes | yes | yes | no | backports or build from source |
| Debian 13 | 2.47 | yes | yes | yes | yes | yes | build from source, or wait for the next release |
| Ubuntu 24.04 LTS | 2.43 | yes | yes | yes | yes | no | `add-apt-repository ppa:git-core/ppa` |
| Alpine 3.22 | 2.49 | yes | yes | yes | yes | yes | move to a newer Alpine release |
| macOS (Xcode tools) | Apple Git, a few releases behind | yes | yes | depends | depends | depends | `brew install git` |
| Windows | Git for Windows 2.56 | yes | yes | yes | yes | yes | `winget install --id Git.Git` |

The hosting side matters as much as your client. A SHA-256 repository cannot be pushed to a host that only speaks SHA-1, and a reftable repository is a purely local choice that any host accepts, because refs travel over the wire in the same protocol either way.

### V.3 What's New in Current Stable

#### `git switch` and `git restore` instead of overloaded `git checkout`

`git checkout` does two unrelated jobs: it moves `HEAD` to a branch, and it overwrites files from the index or a commit. A typo can turn the first into the second. The split commands make the intent explicit and refuse ambiguous input.

```bash
# Before: one command, two meanings
git checkout feature          # switch branch... or restore a file named "feature"?
git checkout -- app.conf      # discard working-tree edits
git checkout -b fix/login     # create and switch

# After: one job each
git switch feature
git restore app.conf
git switch -c fix/login
git switch --detach v1.4.0    # detaching HEAD now needs an explicit flag
```

#### SSH commit signing

Signing with GPG means a second key, a second agent and a keyserver. Since 2.34 Git can sign with an SSH key, often the same Ed25519 key you already use to push, and verify against an `allowed_signers` file.

```bash
# Before: GPG
git config --global user.signingkey 3AA5C34371567BD2
git config --global commit.gpgsign true

# After: SSH
git config --global gpg.format ssh
git config --global user.signingkey ~/.ssh/id_ed25519.pub
git config --global commit.gpgsign true
git config --global tag.gpgsign true
echo "you@example.com $(cat ~/.ssh/id_ed25519.pub)" >> ~/.config/git/allowed_signers
git config --global gpg.ssh.allowedSignersFile ~/.config/git/allowed_signers
git log --show-signature -1   # Good "git" signature for you@example.com
```

#### `rebase --update-refs` for stacked branches

When `part-2` is built on `part-1`, rebasing `part-2` used to leave `part-1` pointing at the old commits, and you had to move it by hand. `--update-refs` moves every local branch that points into the rebased range.

```bash
# Before: rebase the top, then repair each lower branch
git rebase main part-2
git branch -f part-1 part-2~1

# After: one command, or make it the default
git rebase --update-refs main part-2
git config --global rebase.updateRefs true
```

#### `zdiff3` conflict markers

The default conflict style shows only "ours" and "theirs". `zdiff3` adds the common ancestor between `|||||||` and `=======`, and trims lines that both sides share, so you can see what each side actually changed. [examples/03-branching/conflicts-and-rerere.sh](examples/03-branching/conflicts-and-rerere.sh) asserts on the base section.

```bash
git config --global merge.conflictStyle zdiff3
```

#### The reftable backend

The classic "files" backend stores each ref as a file plus a `packed-refs` file. That is slow with hundreds of thousands of refs, cannot express a case-sensitive `Feature` and `feature` on case-insensitive filesystems, and makes multi-ref updates non-atomic. Reftable stores refs in sorted binary tables with atomic updates and keeps reflogs in the same structure.

```bash
# Before: files backend (the default in 2.x)
git init app && ls app/.git/refs/heads

# After: choose reftable for a new repository, or convert an existing one
git init --ref-format=reftable app
git refs migrate --ref-format=reftable      # run inside an existing repository
git rev-parse --show-ref-format             # files | reftable
```

#### `push.autoSetupRemote`

The first push of a new branch used to fail with `fatal: The current branch fix/login has no upstream branch` until you added `-u origin fix/login`. With this setting the first plain `git push` creates the remote branch and sets tracking.

```bash
# Before
git push -u origin fix/login

# After
git config --global push.autoSetupRemote true
git push
```

#### Moving stashes between machines

Stashes live in the reflog of `refs/stash`, which is never pushed. `git stash export` turns them into an ordinary commit chain on a ref you can push, and `git stash import` restores them elsewhere.

```bash
git stash export --to-ref refs/stashes/laptop
git push origin refs/stashes/laptop
# on the other machine
git fetch origin refs/stashes/laptop:refs/stashes/laptop
git stash import refs/stashes/laptop
```

#### Experimental commands in current stable

Git 2.56 ships several commands marked experimental: their options may change, so use them interactively and not in scripts yet.

```bash
git history reword HEAD~2            # change one message without an interactive rebase
git history split HEAD -- src/       # split a commit by pathspec
git last-modified -- src/            # the last commit that touched each path
git repo info --all                  # repository facts (object format, ref format, ...)
git repo structure                   # size and shape report for a repository
```

### V.4 Migration Guide (older 2.x → current stable)

Upgrade the client first, then adopt the new defaults, then migrate repositories. None of these steps rewrites history.

```bash
# 1. Upgrade Git
sudo add-apt-repository ppa:git-core/ppa && sudo apt update && sudo apt install git   # Ubuntu
brew upgrade git                                                                      # macOS
winget upgrade --id Git.Git                                                           # Windows
git --version

# 2. Adopt the modern defaults once per machine
git config --global init.defaultBranch main
git config --global merge.conflictStyle zdiff3
git config --global push.autoSetupRemote true
git config --global rebase.updateRefs true
git config --global rerere.enabled true
git config --global fetch.prune true

# 3. Optional: move a large repository to reftable (local only, reversible)
git refs migrate --ref-format=reftable --dry-run
git refs migrate --ref-format=reftable
```

Renaming `master` to `main` in a shared repository is a coordination task, not a Git feature. Do it in this order so nobody pushes to a branch that no longer exists:

```bash
# Maintainer
git branch -m master main
git push -u origin main
# change the default branch in the hosting settings, retarget open pull requests,
# update CI triggers and branch protection, then:
git push origin --delete master

# Every teammate
git fetch origin --prune
git branch -m master main
git branch -u origin/main main
git remote set-head origin --auto
```

### V.5 Deprecations & Breaking Changes

| Version | Deprecated / removed | Replacement | What breaks and how to fix it |
| --- | --- | --- | --- |
| 2.16 | `git stash save "msg"` (deprecated) | `git stash push -m "msg"` | `save` still works but cannot take pathspecs; scripts should use `push`. |
| 2.23 | `git checkout` for files and branches (discouraged, not removed) | `git restore`, `git switch` | Nothing breaks; new tutorials and hints use the new commands. |
| 2.34 | `git rebase --preserve-merges` (removed) | `git rebase --rebase-merges` | Old scripts fail with an unknown-option error; switch the flag. |
| 2.50 | `recursive` merge implementation (removed) | `ort` | `-s recursive` still works and runs ort; results can differ slightly on rename-heavy merges. |
| current stable | `git pull` on divergent branches with no `pull.rebase`/`pull.ff` set | set `pull.rebase true` or `pull.ff only` | Pull stops with `fatal: Need to specify how to reconcile divergent branches`; choose a policy once. |
| current stable | `git whatchanged` (deprecated, planned removal in Git 3.0) | `git log --raw --no-merges` | Aliases and scripts that call it will break in 3.0. |
| Git 3.0 (planned) | `master` as the built-in default branch name | `main` | Scripts that assume `master` after `git init` break; pass `-b` explicitly. |
| Git 3.0 (planned) | SHA-1 as the default object format, files as the default ref format | SHA-256 and reftable for new repositories | Tools that parse 40-character ids or read `.git/refs` directly break; use `rev-parse` and `for-each-ref`. |
| Git for Windows 2.55 | `git survey` (Windows-only, deprecated) | `git repo structure` | The shim prints a warning; switch to the core command. |

---

## 📋 Table of Contents

- [🆕 Versions, What's New & Migration](#-git-versions-whats-new--migration)
  - [V.1 Release Timeline](#v1-release-timeline)
  - [V.2 Compatibility Matrix](#v2-compatibility-matrix)
  - [V.3 What's New in Current Stable](#v3-whats-new-in-current-stable)
  - [V.4 Migration Guide (older 2.x → current stable)](#v4-migration-guide-older-2x--current-stable)
  - [V.5 Deprecations & Breaking Changes](#v5-deprecations--breaking-changes)
- [1. Stage 1: Git's Data Model, Installation & Configuration](#1-stage-1-gits-data-model-installation--configuration)
  - [1.1 What Version Control Solves and Why Git Is Distributed](#11-what-version-control-solves-and-why-git-is-distributed)
  - [1.2 Installing and Verifying Git](#12-installing-and-verifying-git)
  - [1.3 Configuration Scopes and Essential Settings](#13-configuration-scopes-and-essential-settings)
  - [1.4 The Object Database: Blobs, Trees, Commits and Tags](#14-the-object-database-blobs-trees-commits-and-tags)
  - [1.5 Content Addressing: SHA-1, SHA-256 and Integrity](#15-content-addressing-sha-1-sha-256-and-integrity)
  - [1.6 Refs, HEAD and Detached HEAD](#16-refs-head-and-detached-head)
  - [1.7 Anatomy of the `.git` Directory](#17-anatomy-of-the-git-directory)
  - [1.8 The Three Trees: Working Tree, Index and HEAD](#18-the-three-trees-working-tree-index-and-head)
  - [1.9 Authentication and Commit Signing](#19-authentication-and-commit-signing)
  - [1.10 Pitfalls](#110-pitfalls)
  - [1.11 Best Practices](#111-best-practices)
  - [1.12 Hands-on Exercise](#112-hands-on-exercise)
- [2. Stage 2: The Everyday Workflow: Staging, Committing & History](#2-stage-2-the-everyday-workflow-staging-committing--history)
  - [2.1 Creating and Cloning Repositories](#21-creating-and-cloning-repositories)
  - [2.2 Reading `git status`](#22-reading-git-status)
  - [2.3 Staging Precisely with `git add -p`](#23-staging-precisely-with-git-add--p)
  - [2.4 Diffing the Right Pair of Trees](#24-diffing-the-right-pair-of-trees)
  - [2.5 Committing Well: Atomic Commits and Conventional Commits](#25-committing-well-atomic-commits-and-conventional-commits)
  - [2.6 Ignoring Files and Normalising Them with `.gitattributes`](#26-ignoring-files-and-normalising-them-with-gitattributes)
  - [2.7 Looking Back: `log`, `show` and Revision Syntax](#27-looking-back-log-show-and-revision-syntax)
  - [2.8 Aliases and Productivity Settings](#28-aliases-and-productivity-settings)
  - [2.9 Pitfalls](#29-pitfalls)
  - [2.10 Best Practices](#210-best-practices)
  - [2.11 Hands-on Exercise](#211-hands-on-exercise)
- [3. Stage 3: Branching, Merging & Rebasing](#3-stage-3-branching-merging--rebasing)
  - [3.1 Branches Are Movable Pointers](#31-branches-are-movable-pointers)
  - [3.2 Switching Branches with `switch` and Restoring Files with `restore`](#32-switching-branches-with-switch-and-restoring-files-with-restore)
  - [3.3 Fast-Forward and Three-Way Merges](#33-fast-forward-and-three-way-merges)
  - [3.4 Resolving Conflicts](#34-resolving-conflicts)
  - [3.5 Reusing Resolutions with `rerere`](#35-reusing-resolutions-with-rerere)
  - [3.6 Rebasing: Replaying Commits on a New Base](#36-rebasing-replaying-commits-on-a-new-base)
  - [3.7 Interactive Rebase, Autosquash and Stacked Branches](#37-interactive-rebase-autosquash-and-stacked-branches)
  - [3.8 Cherry-Picking](#38-cherry-picking)
  - [3.9 Choosing an Integration Strategy](#39-choosing-an-integration-strategy)
  - [3.10 Pitfalls](#310-pitfalls)
  - [3.11 Best Practices](#311-best-practices)
  - [3.12 Hands-on Exercise](#312-hands-on-exercise)
- [4. Stage 4: Remotes, Collaboration & Team Workflows](#4-stage-4-remotes-collaboration--team-workflows)
  - [4.1 Managing Remotes](#41-managing-remotes)
  - [4.2 Remote-Tracking Branches and Upstream Configuration](#42-remote-tracking-branches-and-upstream-configuration)
  - [4.3 Fetching vs Pulling](#43-fetching-vs-pulling)
  - [4.4 Pushing Safely with `--force-with-lease`](#44-pushing-safely-with---force-with-lease)
  - [4.5 Branching Strategies: GitHub Flow, Git Flow and Trunk-Based Development](#45-branching-strategies-github-flow-git-flow-and-trunk-based-development)
  - [4.6 Pull Requests and Code Review Etiquette](#46-pull-requests-and-code-review-etiquette)
  - [4.7 Pitfalls](#47-pitfalls)
  - [4.8 Best Practices](#48-best-practices)
- [5. Stage 5: Undoing Changes, Recovery & History Investigation](#5-stage-5-undoing-changes-recovery--history-investigation)
  - [5.1 Discarding Changes with `git restore`](#51-discarding-changes-with-git-restore)
  - [5.2 `git reset`: Moving a Branch and Choosing What Follows](#52-git-reset-moving-a-branch-and-choosing-what-follows)
  - [5.3 Safe Public Undos with `git revert`](#53-safe-public-undos-with-git-revert)
  - [5.4 Cleaning Untracked Files](#54-cleaning-untracked-files)
  - [5.5 The Reflog: Git's Safety Net](#55-the-reflog-gits-safety-net)
  - [5.6 Investigating History with `git log`](#56-investigating-history-with-git-log)
  - [5.7 Code Archaeology with `git blame`](#57-code-archaeology-with-git-blame)
  - [5.8 Finding the Breaking Commit with `git bisect`](#58-finding-the-breaking-commit-with-git-bisect)
  - [5.9 Pitfalls](#59-pitfalls)
  - [5.10 Best Practices](#510-best-practices)
- [6. Stage 6: Scale, Automation & Power Tools](#6-stage-6-scale-automation--power-tools)
  - [6.1 Stashing Work in Progress](#61-stashing-work-in-progress)
  - [6.2 Working on Several Branches with `git worktree`](#62-working-on-several-branches-with-git-worktree)
  - [6.3 Shallow Clones, Partial Clones and Sparse-Checkout](#63-shallow-clones-partial-clones-and-sparse-checkout)
  - [6.4 Client-Side and Server-Side Hooks](#64-client-side-and-server-side-hooks)
  - [6.5 Sharing Hooks: `core.hooksPath`, Husky and lint-staged](#65-sharing-hooks-corehookspath-husky-and-lint-staged)
  - [6.6 Enforcing the Same Rules in CI](#66-enforcing-the-same-rules-in-ci)
  - [6.7 Pitfalls](#67-pitfalls)
  - [6.8 Best Practices](#68-best-practices)
- [M1. Masterclass: Interactive History Surgery](#m1-masterclass-interactive-history-surgery)
  - [M1.1 How the Sequencer Works](#m11-how-the-sequencer-works)
  - [M1.2 Worked Example: Cleaning a Branch Before Review](#m12-worked-example-cleaning-a-branch-before-review)
  - [M1.3 Splitting One Large Commit into Two](#m13-splitting-one-large-commit-into-two)
  - [M1.4 Trade-offs Against the Alternatives](#m14-trade-offs-against-the-alternatives)
  - [M1.5 Production Checklist](#m15-production-checklist)
- [M2. Masterclass: Zero-Dependency Hooks as Quality Gates](#m2-masterclass-zero-dependency-hooks-as-quality-gates)
  - [M2.1 How Hooks Run](#m21-how-hooks-run)
  - [M2.2 Worked Example: A Secret-Scanning `pre-commit` Hook](#m22-worked-example-a-secret-scanning-pre-commit-hook)
  - [M2.3 Where Each Check Belongs](#m23-where-each-check-belongs)
  - [M2.4 Production Checklist](#m24-production-checklist)
- [M3. Masterclass: Disaster Recovery Playbook](#m3-masterclass-disaster-recovery-playbook)
  - [M3.1 How Reachability and Garbage Collection Decide What Survives](#m31-how-reachability-and-garbage-collection-decide-what-survives)
  - [M3.2 Worked Scenarios](#m32-worked-scenarios)
  - [M3.3 Recovery Tools Compared](#m33-recovery-tools-compared)
  - [M3.4 Production Checklist](#m34-production-checklist)
- [7. Stage 7: Staff Git Engineer Interview Handbook & Cheatsheet](#7-stage-7-staff-git-engineer-interview-handbook--cheatsheet)
  - [7.1 Core Concepts (Q1-Q10)](#71-core-concepts-q1-q10)
  - [7.2 Internals & Performance (Q11-Q16)](#72-internals--performance-q11-q16)
  - [7.3 Architecture & Design (Q17-Q22)](#73-architecture--design-q17-q22)
  - [7.4 Scenario & Debugging Questions (Q23-Q25)](#74-scenario--debugging-questions-q23-q25)
  - [7.5 Staff Cheatsheet](#75-staff-cheatsheet)
- [🧪 Example Projects](#-example-projects)
- [📝 Cheat Sheets](#-cheat-sheets)
- [📚 Resources](#-resources)
- [🤝 Contributing](#-contributing)
- [📄 License](#-license)
- [🙏 Acknowledgments](#-acknowledgments)
- [🌐 Connect with me](#-connect-with-me)
- [☕ Support](#-support)

---

## 1. Stage 1: Git's Data Model, Installation & Configuration

This stage explains what Git stores and where, before any workflow advice. You need a terminal and Git 2.45 or newer; no prior Git knowledge is assumed. Afterwards you can build a commit by hand with plumbing commands, predict what `HEAD` points at in any state, and configure a machine so identity, line endings and signing are correct from the first commit.

```mermaid
flowchart TD
    WT["Working tree: files on disk"] -->|"git add"| IDX["Index: .git/index"]
    IDX -->|"git commit"| OBJ["Object store: .git/objects"]
    OBJ --> C["commit object"]
    C --> T["tree object"]
    T --> B["blob objects"]
    REF["refs/heads/main"] -->|"points at"| C
    HEAD["HEAD"] -->|"ref: refs/heads/main"| REF
```

### 1.1 What Version Control Solves and Why Git Is Distributed

A version control system records every state of a set of files, who produced it and why, and lets several people change those files at the same time without overwriting each other. Without one, teams fall back to copies named `final-v2-reviewed`, lose the reason behind a change, and cannot answer "what did production run last Tuesday?".

Centralized systems (Subversion, Perforce, TFVC) keep the full history on one server. A client holds a working copy of one revision and asks the server for everything else: log, diff, branch, commit. Distributed systems (Git, Mercurial) give every clone the complete history. The server you push to is a convention, not a technical requirement.

```mermaid
flowchart LR
    subgraph Centralized
        S["Central server: full history"]
        D1["Dev 1: one revision"] -->|"commit needs network"| S
        D2["Dev 2: one revision"] -->|"commit needs network"| S
    end
    subgraph Distributed
        H["Host, e.g. GitHub: full history"]
        L1["Dev 1: full history"] <-->|"push / fetch"| H
        L2["Dev 2: full history"] <-->|"push / fetch"| H
    end
```

| Concern | Centralized (Subversion, Perforce) | Distributed (Git) |
| --- | --- | --- |
| Commit, log, diff, branch | Network round trip to the server | Local disk, usually milliseconds |
| Offline work | Read-only or impossible | Everything except push and fetch |
| Server loss | History is gone unless backed up | Every clone is a full backup |
| Branching cost | Server-side copy, often discouraged | A 41-byte pointer, created freely |
| Access control | Per-path permissions on the server | Per-repository; path-level control needs separate repos or server hooks |
| Huge binary assets | Strong (file locking, partial checkouts) | Needs Git LFS, partial clone or sparse-checkout |

Git was written in April 2005 by Linus Torvalds after the Linux kernel lost its free licence for BitKeeper. The design goals came from kernel development: applying patches in seconds, merging thousands of branches, and making history tamper-evident so that a corrupted or malicious change is detected. Those goals explain the data model in the rest of this stage: Git stores **snapshots**, not diffs, and names every object by the hash of its content.

### 1.2 Installing and Verifying Git

Install current stable from the platform's preferred source, then check that the binary on your `PATH` is the one you just installed. Machines often have an old system Git that shadows a newer one.

```bash
# Debian / Ubuntu (the PPA tracks current stable; the distro package lags)
sudo add-apt-repository ppa:git-core/ppa
sudo apt update && sudo apt install git

# Fedora / RHEL
sudo dnf install git

# macOS (Xcode's Apple Git is older; Homebrew tracks upstream)
brew install git

# Windows (Git for Windows, includes Git Bash and Git Credential Manager)
winget install --id Git.Git -e

# Verify
command -v git            # which binary runs
git --version             # git version 2.56.0
git version --build-options | grep -E 'default-(hash|ref-format)'
```

`git version --build-options` reports the default hash function (`sha1`) and ref storage format (`files`) your build uses for new repositories. Both will change in Git 3.0, so it is the first thing to check when a script behaves differently on a new machine.

### 1.3 Configuration Scopes and Essential Settings

Git reads configuration from several files and the most specific one wins. Each setting is a `section.key = value` pair, and `git config` reads or writes one file at a time.

```mermaid
flowchart TD
    SYS["system: /etc/gitconfig"] --> GLB["global: ~/.gitconfig or ~/.config/git/config"]
    GLB --> INC["includeIf files, pulled in by matching rules"]
    INC --> LOC["local: .git/config"]
    LOC --> WKT["worktree: .git/config.worktree"]
    WKT --> CLI["command line: git -c key=value"]
    CLI --> EFF["effective value: last one read wins"]
```

| Scope | File | Flag | Typical content |
| --- | --- | --- | --- |
| system | `/etc/gitconfig` (or `C:\Program Files\Git\etc\gitconfig`) | `--system` | Installer defaults, credential helper |
| global | `~/.gitconfig` or `~/.config/git/config` | `--global` | Your identity, editor, aliases, defaults |
| local | `.git/config` | `--local` (default when writing) | Remotes, branch tracking, repo-specific overrides |
| worktree | `.git/config.worktree` | `--worktree` | Settings for one linked worktree (needs `extensions.worktreeConfig`) |
| command | none | `git -c key=value` | One-off overrides in scripts and CI |

```bash
git config --global user.name  "Ada Example"
git config --global user.email "ada@example.com"

git config --list --show-origin --show-scope   # every value, its file and its scope
git config --show-scope --get user.email      # which scope won for one key
git config --get-all user.email               # every definition, in read order
git config --global --unset pull.ff           # remove a key from one scope
git config --global --edit                    # open the file in your editor
```

**Conditional includes** solve the classic "work commits signed with my personal email" problem. Every repository under a directory picks up an extra file:

```ini
# ~/.gitconfig
[user]
    name = Ada Example
    email = ada@personal.example
[includeIf "gitdir:~/work/"]
    path = ~/.gitconfig-work

# ~/.gitconfig-work
[user]
    email = ada@company.example
    signingkey = ~/.ssh/id_ed25519_work.pub
```

The trailing slash in `gitdir:~/work/` matters: it matches every repository below that directory. Other conditions are `gitdir/i:` (case-insensitive, useful on Windows and macOS), `onbranch:release/*` and `hasconfig:remote.*.url:https://github.com/acme/**`, which keys the identity off the remote instead of the folder. [examples/02-everyday/config-scopes.sh](examples/02-everyday/config-scopes.sh) checks precedence and `includeIf` against a real config.

A sensible baseline for a new machine, with the reason for each line:

```bash
git config --global init.defaultBranch main          # new repos start on main, matching most hosts
git config --global core.editor "code --wait"        # editor for commit messages; --wait blocks until closed
git config --global pull.rebase true                 # pull replays your local commits instead of merging
git config --global push.autoSetupRemote true        # first push of a branch sets its upstream
git config --global fetch.prune true                 # delete remote-tracking refs for branches deleted upstream
git config --global merge.conflictStyle zdiff3       # show the common ancestor in conflicts
git config --global rerere.enabled true              # remember conflict resolutions
git config --global diff.algorithm histogram         # more readable diffs for moved code
git config --global core.autocrlf input              # macOS/Linux: never write CRLF into the repo
# Windows: prefer a .gitattributes file (section 2.6); if you must, core.autocrlf true
```

Line endings deserve one rule: decide them in the repository, not on each machine. A committed `.gitattributes` with `* text=auto eol=lf` gives every clone the same result regardless of anyone's `core.autocrlf`, which is why section 2.6 prefers it.

### 1.4 The Object Database: Blobs, Trees, Commits and Tags

Git is a content-addressable key-value store with a version control interface on top. The store lives in `.git/objects` and holds four object types. Every object is `"<type> <size>\0<content>"`, compressed with zlib, and its name is the hash of those bytes.

| Object | Holds | Does **not** hold | Created by |
| --- | --- | --- | --- |
| blob | The bytes of one file | Filename, mode, timestamps | `git add`, `hash-object -w` |
| tree | Sorted entries: mode, type, id, name | File contents | `git commit`, `write-tree`, `mktree` |
| commit | One tree id, parent ids, author, committer, message | Diffs | `git commit`, `commit-tree` |
| tag (annotated) | Target id and type, tagger, message, optional signature | | `git tag -a`, `git tag -s` |

```mermaid
classDiagram
    class Commit {
        tree : id
        parents : zero or more ids
        author : name email time
        committer : name email time
        message : text
    }
    class Tree {
        entries : mode type id name
    }
    class Blob {
        content : bytes
    }
    class Tag {
        object : id
        type : commit
        tagger : name email time
        message : text
    }
    Commit --> Tree : root tree
    Commit --> Commit : parents
    Tree --> Tree : subdirectory
    Tree --> Blob : file
    Tag --> Commit : target
```

Plumbing commands expose each step that `git add` and `git commit` hide. This sequence is the core of [examples/01-internals/objects.sh](examples/01-internals/objects.sh):

```bash
git init -q -b main objects && cd objects

printf 'hello\n' > greeting.txt
git hash-object -w greeting.txt               # ce013625030ba8dba906f756967f9e9ca394464a
printf 'blob 6\0hello\n' | sha1sum            # the same id, computed without Git
git cat-file -t ce01362                       # blob
git cat-file -p ce01362                       # hello

git update-index --add greeting.txt           # put the blob in the index under a name
tree=$(git write-tree)                        # turn the index into a tree object
git ls-tree "$tree"                           # 100644 blob ce0136...    greeting.txt

commit=$(echo 'chore: first snapshot' | git commit-tree "$tree")
git cat-file -p "$commit"                     # tree, author, committer, blank line, message
git update-ref refs/heads/main "$commit"      # now a branch exists
git log --oneline                             # porcelain sees the plumbing commit
```

| Line / API | Role | What happens at runtime |
| :--- | :--- | :--- |
| `hash-object -w` | Store a blob | Prepends `blob 6\0`, hashes, compresses and writes `.git/objects/ce/013625...` |
| `cat-file -t` / `-p` / `-s` | Inspect any object | Decompresses the object and prints its type, pretty content or size |
| `update-index --add` | Stage a path | Writes an index entry: path, mode, blob id, stat data |
| `write-tree` | Snapshot the index | Writes one tree per directory, bottom up, and prints the root tree id |
| `commit-tree <tree>` | Create a commit | Reads the message from stdin, adds author and committer from env or config, writes the object |
| `update-ref` | Move a branch | Writes the new id to `refs/heads/main` and appends a reflog entry |

Three consequences follow. Identical content is stored once, whatever it is called and wherever it lives (`copy.txt` and `greeting.txt` share one blob in the example). Renaming a file creates no new blob, only a new tree. And a "diff" is always computed on demand by comparing two trees; Git never stores one, although packfiles compress similar objects as deltas for storage (section 1.7).

### 1.5 Content Addressing: SHA-1, SHA-256 and Integrity

Because an object's name is the hash of its content, the name changes if one byte changes. A commit's hash covers its tree id and its parent ids, and the tree id covers every blob id, so **one commit id authenticates the entire history behind it**. Changing an old commit changes every descendant id. That is why rewriting published history is visible to everyone, and why a signed tag or commit vouches for the whole tree.

```mermaid
flowchart LR
    C3["commit C3"] -->|"parent id"| C2["commit C2"]
    C2 -->|"parent id"| C1["commit C1"]
    C3 -->|"tree id"| T3["tree"]
    T3 -->|"blob id"| B3["blob: app.js"]
    X["edit one byte of an old blob"] -.->|"new blob id, new tree id"| C1
    C1 -.->|"new C1 id forces new C2 and C3 ids"| C3
```

Git has used SHA-1 since 2005. SHA-1 collisions became practical in 2017 (the "SHAttered" PDFs), so Git compiles in SHA-1 collision detection (`SHA1_DC` in the build options) and rejects objects that show the known attack pattern. The long-term fix is SHA-256, available with `--object-format=sha256` since 2.29:

```bash
git init --object-format=sha256 modern
git -C modern rev-parse --show-object-format      # sha256
git -C modern config extensions.objectFormat     # sha256
```

| | SHA-1 repository | SHA-256 repository |
| --- | --- | --- |
| Id length | 40 hex characters | 64 hex characters |
| Default for `git init` | Yes in 2.x | Planned default in Git 3.0 |
| Hosting support | Universal | Growing; check your host before choosing it |
| Converting an existing repository | n/a | Requires rewriting every object; there is no in-place switch yet |
| Tools that hard-code 40-character ids | Work | Break; use `rev-parse --short` and avoid length assumptions |

`git fsck --full --strict` recomputes every object's hash and checks links between objects; [examples/01-internals/hash-formats.sh](examples/01-internals/hash-formats.sh) runs it and confirms that the header format is identical in both hash functions.

### 1.6 Refs, HEAD and Detached HEAD

Objects are immutable and anonymous. **Refs** give them names you can move. A ref is a name under `refs/` that holds an object id (`refs/heads/main`, `refs/tags/v1.0.0`, `refs/remotes/origin/main`). A **symbolic ref** holds the name of another ref instead of an id. `HEAD` is normally symbolic: it names the branch you are on, and that branch names the commit.

```mermaid
stateDiagram-v2
    [*] --> OnBranch: git switch main
    OnBranch --> OnBranch: git commit moves the branch, HEAD follows
    OnBranch --> Detached: git switch --detach v1.0.0
    Detached --> Detached: git commit moves only HEAD
    Detached --> OnBranch: git switch main
    Detached --> Rescued: git switch -c keep-it
    Rescued --> OnBranch
    note right of Detached
        HEAD holds a raw commit id.
        Commits made here are reachable
        only from the reflog once you leave.
    end note
```

```bash
cat .git/HEAD                       # ref: refs/heads/main
git symbolic-ref HEAD               # refs/heads/main
git rev-parse main                  # the commit id main points at
git branch feature                  # writes one ref; copies no files
git switch --detach HEAD~1          # HEAD now holds an id: "detached HEAD"
git symbolic-ref -q HEAD || echo detached
git switch -c rescue                # turn the detached state into a branch
```

Detached HEAD is normal during `git bisect`, `git rebase` and when CI checks out a tag or a pull request merge ref. It only bites when you commit there and then switch away: no branch contains those commits, so they disappear from `git log` and are eventually garbage collected. Git prints the id when you leave, and `HEAD@{1}` in the reflog remembers it, which is exactly what [examples/01-internals/refs.sh](examples/01-internals/refs.sh) uses to rescue an "orphaned" experiment.

Ref names in day-to-day use:

| Name | Meaning |
| --- | --- |
| `HEAD` | What is checked out now |
| `ORIG_HEAD` | Where `HEAD` was before the last reset, rebase or merge |
| `FETCH_HEAD` | What the last `git fetch` downloaded |
| `MERGE_HEAD` | The commit being merged during a conflicted merge |
| `main@{1}` | Where `main` was one move ago (reflog) |
| `main@{upstream}` or `main@{u}` | The remote-tracking branch `main` follows |
| `@` | Shorthand for `HEAD` |

**Storage of refs is an implementation detail.** With the default "files" backend a ref starts as a loose file `.git/refs/heads/main` (40 hex characters plus a newline, which is where "a branch is 41 bytes" comes from), and `git pack-refs` or `git gc` moves it into `.git/packed-refs`. With the reftable backend (2.45+) there are no per-ref files at all. Scripts must use `git rev-parse`, `git for-each-ref` and `git update-ref`, never `cat .git/refs/...`.

### 1.7 Anatomy of the `.git` Directory

| Path | Purpose | Safe to touch by hand? |
| :--- | :--- | :--- |
| `HEAD` | Current branch (`ref: refs/heads/main`) or a raw id when detached | No; use `switch` or `symbolic-ref` |
| `config` | Local configuration | Yes, or `git config --local` |
| `index` | Binary staging area: one entry per tracked path with blob id, mode and stat data | No |
| `objects/xx/yyyy...` | Loose objects, named by the first two hex characters and the rest | No |
| `objects/pack/*.pack`, `*.idx`, `*.rev` | Packfiles holding many objects with delta compression, their index and reverse index | No |
| `objects/info/alternates` | Borrow objects from another repository (used by `clone --reference`) | Carefully |
| `refs/heads/`, `refs/tags/`, `refs/remotes/` | Loose refs (files backend only) | No; use `update-ref` |
| `packed-refs` | Many refs in one sorted file (files backend) | No |
| `reftable/` | Ref tables (reftable backend) | No |
| `logs/` | Reflogs for `HEAD` and each branch | No; use `git reflog` |
| `hooks/` | Sample hooks; real hooks are executable files named after the event | Yes |
| `info/exclude` | Per-clone ignore rules that are never committed | Yes |
| `rr-cache/` | Recorded conflict resolutions for `rerere` | Rarely |
| `worktrees/` | Metadata for linked worktrees | No; use `git worktree` |

Loose objects are convenient to write and slow to read in bulk. `git gc` (also triggered automatically as `git maintenance` or `gc --auto`) packs them: it groups objects, stores similar ones as deltas against each other, and writes an `.idx` for binary search. Delta compression inside packs is a storage optimisation only. The logical model remains full snapshots, which is why `git checkout` of an old commit does not "replay" anything.

```bash
git count-objects -vH        # loose objects, packs, size on disk
git verify-pack -v .git/objects/pack/pack-*.idx | sort -k3 -n | tail -5   # largest objects
git cat-file --batch-all-objects --batch-check | head                   # every object id, type and size
```

### 1.8 The Three Trees: Working Tree, Index and HEAD

At any moment a tracked file can exist in three versions: the committed one in `HEAD`, the staged one in the index, and the one on disk in the working tree. Most Git commands are defined by which of these they read and which they write.

```mermaid
sequenceDiagram
    participant W as Working tree
    participant I as Index
    participant H as HEAD commit
    W->>I: git add (writes the blob, updates the index entry)
    I->>H: git commit (write-tree, commit-tree, move branch)
    H-->>I: git restore --staged (index entry from HEAD)
    I-->>W: git restore (file from index)
    H-->>W: git restore --source=HEAD --staged --worktree
    Note over W,H: git diff = W vs I, git diff --staged = I vs H, git diff HEAD = W vs H
```

`git status --porcelain` prints two columns, `XY` (shown in quotes below because one of them is often a space). **X** compares the index with `HEAD`, **Y** compares the working tree with the index:

| Code | Meaning |
| --- | --- |
| `"M "` | Modified and staged; working tree matches index |
| `" M"` | Modified on disk, not staged |
| `MM` | Staged once, then edited again |
| `"A "` | New file, staged |
| `"D "` / `" D"` | Deletion staged / deletion not staged |
| `"R "` | Rename staged (detected by content similarity) |
| `UU` | Both sides modified during a conflict |
| `??` | Untracked |
| `!!` | Ignored (shown with `--ignored`) |

[examples/01-internals/three-trees.sh](examples/01-internals/three-trees.sh) produces `MM` deliberately and reads all three versions:

```bash
printf 'port=8080\n' > config.txt && git add config.txt   # index: 8080
printf 'port=9090\n' > config.txt                         # working tree: 9090
git status --porcelain       # MM config.txt
git show HEAD:config.txt     # port=3000  (HEAD)
git show :config.txt         # port=8080  (index, stage 0)
cat config.txt               # port=9090  (working tree)
git commit -m "chore: use port 8080"   # records 8080, not 9090
```

The index is also why `git add` is cheap to undo but not free: it already wrote the blob to the object store. A staged-then-unstaged secret is still in `.git/objects` until garbage collection, which matters in section 5 when you clean up a leaked credential.

### 1.9 Authentication and Commit Signing

Git itself does not authenticate anyone; the transport does. Over **SSH** your key proves who you are to the host. Over **HTTPS** the host asks for a token, and a credential helper stores it.

```bash
# SSH: one Ed25519 key per machine
ssh-keygen -t ed25519 -C "ada@example.com" -f ~/.ssh/id_ed25519
eval "$(ssh-agent -s)" && ssh-add ~/.ssh/id_ed25519
cat ~/.ssh/id_ed25519.pub            # paste into the host's SSH keys page
ssh -T git@github.com                # "Hi ada! You've successfully authenticated"

# HTTPS: let a helper store the token, never put it in the URL
git config --global credential.helper manager      # Git Credential Manager (Windows, macOS, Linux)
git config --global credential.helper osxkeychain  # macOS keychain
git config --global credential.helper libsecret    # Linux desktop keyring, if installed
```

Authentication says who pushed. **Signing** says who wrote a commit or tag, and survives being copied to any other repository. Anyone can set `user.email` to your address; only you can produce a signature that verifies against your key.

| | GPG signing | SSH signing (2.34+) |
| --- | --- | --- |
| Setup | `gpg --full-generate-key`, export public key | Reuse or create an SSH key |
| Config | `user.signingkey <KEYID>` | `gpg.format ssh`, `user.signingkey ~/.ssh/key.pub` |
| Local verification | Keyring | `gpg.ssh.allowedSignersFile` |
| Expiry and revocation | Built into the key | Manage in `allowed_signers` (`valid-after`, `valid-before`) |
| Host "Verified" badge | Upload the GPG public key | Upload the SSH key as a signing key |

```bash
# GPG variant
gpg --full-generate-key
gpg --list-secret-keys --keyid-format=long          # copy the long key id
git config --global user.signingkey <KEYID>
git config --global commit.gpgsign true

# Verify either kind
git log --show-signature -1
git verify-commit HEAD
git verify-tag v1.0.0
```

### 1.10 Pitfalls

| Pitfall | Symptom | Fix |
| --- | --- | --- |
| No identity configured | `Author identity unknown *** Please tell me who you are.` | Set `user.name` and `user.email` globally, or per directory with `includeIf`. |
| Work commits made with a personal email | Host shows an unknown avatar; signature or CLA checks fail | `includeIf "gitdir:~/work/"` with a work identity; fix recent commits with `git commit --amend --reset-author`. |
| Reading `.git/refs/heads/<branch>` in scripts | Works until `git gc` packs refs, then `No such file or directory` | Use `git rev-parse <branch>` or `git for-each-ref`. |
| Committing in detached HEAD and switching away | `Warning: you are leaving 1 commit behind, not connected to any of your branches` | `git branch keep <id>` straight away, or find it later with `git reflog`. |
| `core.autocrlf` set differently on each machine | Whole-file diffs that only change line endings; `warning: in the working copy of 'x', LF will be replaced by CRLF` | Commit `.gitattributes` with `* text=auto eol=lf` and renormalise once with `git add --renormalize .`. |
| Assuming 40-character ids | Scripts fail or truncate ids in SHA-256 repositories | Use `git rev-parse --short` and never hard-code the id length. |
| Old system Git shadows the new install | `git switch` is not a git command, or a newer flag is "unknown option" | `command -v git`, fix `PATH` order, re-check `git --version`. |
| Token embedded in a remote URL | Token visible in `git remote -v`, shell history and CI logs | Remove it with `git remote set-url`, rotate the token, use a credential helper. |

### 1.11 Best Practices

- Run `git config --list --show-origin` on a new machine before your first commit: it shows which file sets each value, including installer defaults you did not choose.
- Keep identity per directory with `includeIf`: it is the only setup that cannot forget to switch email.
- Sign tags at least, and commits if your host enforces it: a signature is the only proof of authorship that survives a copy.
- Script against plumbing (`rev-parse`, `for-each-ref`, `cat-file`, `update-ref`): their output is stable across versions and storage backends, while porcelain output can change.
- Put line-ending rules in `.gitattributes`, not in each developer's `core.autocrlf`: the repository then behaves the same for everyone.
- Treat anything you have `git add`-ed as stored: blobs exist from the moment they are staged, even if never committed.

### 1.12 Hands-on Exercise

Build a repository **using plumbing commands only** (`hash-object`, `mktree` or `update-index` plus `write-tree`, `commit-tree`, `update-ref`). It must contain:

1. A first commit with `README.md` and an executable `src/main.sh` inside a subdirectory.
2. A second commit whose parent is the first and which adds `CHANGELOG.md`.
3. `main` pointing at the second commit, and a working tree that matches it.

Expected checks, all from porcelain commands:

```text
$ git rev-list --count main
2
$ git ls-tree main src/main.sh
100755 blob <id>    src/main.sh
$ git diff --name-only main~1 main
CHANGELOG.md
$ git status --porcelain
(no output)
```

Solution: [examples/01-internals/exercise-plumbing-commit.sh](examples/01-internals/exercise-plumbing-commit.sh). Run it with `bash examples/01-internals/exercise-plumbing-commit.sh`.

[Back to top ⤴️](#-table-of-contents)

---

## 2. Stage 2: The Everyday Workflow: Staging, Committing & History

This stage covers the loop you run dozens of times a day: inspect, stage, commit, look back. It assumes Stage 1's three trees. Afterwards you can split a messy working tree into reviewable commits, enforce a commit message convention with a hook, write ignore and attribute rules that behave the same on every machine, and address any commit with revision syntax.

```mermaid
flowchart LR
    E["edit files"] --> S["git status / git diff"]
    S --> A["git add -p"]
    A --> D["git diff --staged"]
    D --> C["git commit"]
    C --> H["commit-msg hook checks the message"]
    H --> L["git log / git show"]
    L --> E
```

### 2.1 Creating and Cloning Repositories

`git init` creates `.git` in the current or named directory; it never touches existing files. `git clone` creates a directory, initialises a repository, adds the source as remote `origin`, fetches everything, creates remote-tracking branches, and checks out the remote's default branch.

```bash
git init -b main my-project          # -b avoids depending on init.defaultBranch
git init --bare /srv/git/app.git     # no working tree: what a server hosts

git clone git@github.com:TheLearningHubOrg/learn-git.git           # SSH
git clone https://github.com/TheLearningHubOrg/learn-git.git       # HTTPS
git clone --branch v1.0.0 --depth 1 <url>                          # one tag, no history
git clone --recurse-submodules <url>                               # also clone submodules
git clone --filter=blob:none <url>                                 # all history, file contents on demand
```

```mermaid
sequenceDiagram
    participant You
    participant Local as New local repository
    participant Origin as Remote origin
    You->>Local: git clone url
    Local->>Origin: list refs (protocol v2)
    Origin-->>Local: refs and default branch
    Local->>Origin: want these commits
    Origin-->>Local: packfile with commits, trees, blobs
    Local->>Local: create refs/remotes/origin/*
    Local->>Local: create main tracking origin/main, check it out
```

| Clone variant | Downloads | Use it for |
| --- | --- | --- |
| full (default) | Every commit, tree and blob | Daily development |
| `--depth 1` (shallow) | One commit's tree, no history | CI builds that never look at history |
| `--filter=blob:none` (blobless) | All commits and trees, blobs on first checkout | Large repositories where you still need `log` and `blame` |
| `--filter=tree:0` (treeless) | Commits only, trees and blobs on demand | Throwaway CI checkouts of huge repositories |
| `--bare` | Everything, no working tree | Servers and mirrors |
| `--mirror` | Everything including all refs, set up to mirror | Backups and migrations between hosts |

Shallow and partial clones are covered in depth in Stage 6.

### 2.2 Reading `git status`

`git status` is the command to run before every other command. The long format explains itself; the short format is what you read once you know the codes from section 1.8.

```bash
git status                 # long form with hints
git status -sb             # short form plus "## main...origin/main [ahead 1]"
git status --porcelain=v2  # stable, machine-readable output for scripts
git status --ignored       # also list ignored files (!!)
```

```text
$ git status -sb
## main...origin/main [ahead 2, behind 1]
M  src/api.sh
 M README.md
MM src/server.sh
?? notes.txt
```

Read the header first: `ahead 2, behind 1` means two local commits are not on the remote and one remote commit is not local, so a plain `git push` will be rejected until you integrate. Then read the columns: `src/api.sh` is fully staged, `README.md` is not staged at all, and `src/server.sh` has both a staged and a later unstaged change, so committing now would record the older version.

### 2.3 Staging Precisely with `git add -p`

The index exists so a commit can contain **part** of your working tree. `git add -p` walks each changed hunk and asks what to do.

```bash
git add src/api.sh          # one file
git add src/                # a directory
git add -A                  # every change in the repository, including deletions
git add -u                  # only files Git already tracks (no new files)
git add -p src/server.sh    # choose hunk by hunk
git add -N new-file.sh      # "intent to add": makes a new file visible to git diff and add -p
```

| Key | Action in `git add -p` |
| --- | --- |
| `y` / `n` | Stage this hunk / skip it |
| `s` | Split into smaller hunks where unchanged lines separate them |
| `e` | Edit the hunk by hand (delete `+` lines you do not want, turn `-` into context) |
| `a` / `d` | Stage / skip this and all later hunks in the file |
| `q` | Quit, keeping what was staged so far |
| `/regex` | Jump to a hunk matching the regex |
| `?` | Help |

[examples/02-everyday/staging.sh](examples/02-everyday/staging.sh) feeds `y` then `n` to `git add -p` and proves that one file can then be both staged and modified:

```bash
seq 1 20 > numbers.txt && git add numbers.txt && git commit -qm "chore: add numbers"
sed -i -e 's/^2$/two/' -e 's/^19$/nineteen/' numbers.txt   # two far-apart edits
printf 'y\nn\n' | git add -p numbers.txt                     # stage the first, skip the second
git status --porcelain                                       # MM numbers.txt
git restore --staged numbers.txt                             # unstage, keep the edits
```

The same selective behaviour exists elsewhere: `git restore -p`, `git reset -p`, `git stash push -p` and `git commit -p` all use the hunk prompt.

### 2.4 Diffing the Right Pair of Trees

Every diff compares two things. Pick the pair first, then the output format.

| Command | Compares | Answers |
| --- | --- | --- |
| `git diff` | working tree vs index | What have I not staged yet? |
| `git diff --staged` (`--cached`) | index vs `HEAD` | What will the next commit contain? |
| `git diff HEAD` | working tree vs `HEAD` | Everything since the last commit |
| `git diff main...feature` | merge base vs `feature` | What does the branch add? (what a pull request shows) |
| `git diff main feature` | tip vs tip | How do the two tips differ right now? |
| `git diff A B -- path` | two commits, one path | How did this file change? |

```bash
git diff --stat                    # files changed, insertions, deletions
git diff --name-status main...HEAD # A/M/D/R per file on this branch
git diff --word-diff               # [-old-]{+new+} inside a line: good for prose
git diff --color-moved             # moved blocks in a different colour
git diff -w                        # ignore whitespace changes
git diff --diff-algorithm=histogram
git diff --check                   # whitespace errors and leftover conflict markers
git difftool -t vimdiff            # external side-by-side tool
```

The default Myers algorithm finds a minimal edit script, which sometimes aligns unrelated braces and blank lines. `histogram` (and `patience`, which it extends) anchors on lines that occur once, so functions that moved or were inserted come out as one clean block. It costs almost nothing, which is why the baseline config in 1.3 sets `diff.algorithm histogram`.

### 2.5 Committing Well: Atomic Commits and Conventional Commits

A good commit does one thing, builds and passes tests on its own, and explains **why** in its message. Atomic commits make review, `git revert`, `git bisect` and cherry-picking work; a commit that mixes a refactor with a fix makes all four harder.

```bash
git commit                          # opens the editor: subject, blank line, body
git commit -m "fix(api): reject empty request bodies"
git commit -v                       # shows the staged diff in the editor while you write
git commit --amend                  # replace the last commit (new id); only before pushing
git commit --amend --no-edit        # add staged changes, keep the message
git commit --fixup=<commit>         # "fixup! <subject>" for later autosquash (section 3.7)
git commit --allow-empty -m "ci: trigger rebuild"
```

**Conventional Commits** add a machine-readable prefix so tools can generate changelogs and pick the next version number. This repository's `releases.yml` does exactly that.

```text
<type>(<optional scope>)<optional !>: <description>

<optional body: what and why, wrapped at ~72 columns>

<optional footers, e.g. "Refs: #142" or "BREAKING CHANGE: ...">
```

| Type | Use for | Version bump |
| --- | --- | --- |
| `feat` | A user-visible feature | minor |
| `fix` | A bug fix | patch |
| `perf` | A performance improvement | patch |
| `refactor` | Code change with no behaviour change | none |
| `docs`, `style`, `test`, `build`, `ci`, `chore` | Everything else | none |
| any type with `!` or a `BREAKING CHANGE:` footer | Incompatible change | major |
| `revert` | Reverting an earlier commit | depends on what is reverted |

```text
feat(auth): rotate refresh tokens on every use

Reusing a refresh token now revokes the whole token family, which
limits the damage of a stolen token to one request.

Refs: #142
```

A convention only holds if something enforces it. [examples/02-everyday/bin/conventional-commit.sh](examples/02-everyday/bin/conventional-commit.sh) is a dependency-free validator you can install as a `commit-msg` hook:

```bash
#!/usr/bin/env bash
set -euo pipefail
readonly TYPES="feat fix docs style refactor perf test build ci chore revert"
readonly MAX_HEADER=72
msg_file="${1:?usage: conventional-commit.sh <commit-message-file>}"
header="$(grep -v '^#' "$msg_file" | sed -n '/[^[:space:]]/{p;q;}')"
[[ -n "$header" ]] || { echo "commit-msg: empty commit message" >&2; exit 1; }
[[ "$header" =~ ^(Merge|Revert\ \"|fixup!\ |squash!\ |amend!\ ) ]] && exit 0

pattern='^([a-z]+)(\(([a-z0-9._/-]+)\))?(!)?: (.+)$'
[[ "$header" =~ $pattern ]] || { echo "commit-msg: header must look like 'type(scope)!: description'" >&2; exit 1; }
type="${BASH_REMATCH[1]}" bang="${BASH_REMATCH[4]}" description="${BASH_REMATCH[5]}"
# ...type, length, trailing period and capitalisation checks, then:
if [[ -n "$bang" ]] || grep -q '^BREAKING[ -]CHANGE: ' "$msg_file"; then echo "breaking"; fi
```

| Line / API | Role | What happens at runtime |
| :--- | :--- | :--- |
| `"$1"` (`msg_file`) | Hook argument | Git passes the path of `.git/COMMIT_EDITMSG`; the hook reads the message from it |
| `grep -v '^#'` then `sed -n '/[^[:space:]]/{p;q;}'` | Find the subject | Drops editor comment lines and prints the first non-blank line |
| `^(Merge\|Revert \"\|fixup! ...)` | Allow Git's own messages | Merge commits and autosquash markers are written by Git and must not be blocked |
| `pattern` and `BASH_REMATCH` | Parse the header | Captures type, optional scope, optional `!` and description |
| `exit 1` | Reject | Git aborts the commit and keeps the message in `.git/COMMIT_EDITMSG` |
| `echo "breaking"` | Signal | Release scripts can detect a breaking change without re-parsing |

Install it once per clone with a versioned hooks directory, which is what [examples/02-everyday/commit-msg-hook.sh](examples/02-everyday/commit-msg-hook.sh) tests:

```bash
mkdir -p .githooks
printf '#!/bin/sh\nexec bash examples/02-everyday/bin/conventional-commit.sh "$1"\n' > .githooks/commit-msg
chmod +x .githooks/commit-msg
git config core.hooksPath .githooks
git commit -m "wip"                 # commit-msg: header must look like 'type(scope)!: description'
git commit -m "chore: add file"     # accepted
```

Client hooks are a convenience, not a control: `git commit --no-verify` skips them, and the example asserts exactly that. Run the same script in CI on every commit of a pull request (`git log --format=%B -n1 <sha>` per commit) so the rule cannot be bypassed.

### 2.6 Ignoring Files and Normalising Them with `.gitattributes`

`.gitignore` decides which **untracked** files Git offers to add. It has no effect on files already tracked.

```mermaid
flowchart TD
    P["untracked path"] --> Q{"matches a rule?"}
    Q -->|"no"| U["shown as ?? untracked"]
    Q -->|"yes"| N{"last matching rule is a !negation?"}
    N -->|"no"| I["ignored"]
    N -->|"yes"| D{"is a parent directory ignored?"}
    D -->|"yes"| I
    D -->|"no"| U
```

Rules are read from several sources; later and more specific sources win:

| Source | Shared with the team? | Use for |
| --- | --- | --- |
| `.gitignore` in any directory | Yes, committed | Build output, dependencies, generated files |
| `.git/info/exclude` | No | Your local scratch files in one clone |
| `core.excludesFile` (default `~/.config/git/ignore`) | No | Editor and OS files: `.idea/`, `.DS_Store` |

| Pattern | Matches |
| --- | --- |
| `*.log` | Any `.log` file at any depth |
| `/secret.env` | Only at the directory of this `.gitignore` |
| `build/` | A directory named `build` anywhere (not a file) |
| `docs/*.pdf` | PDFs directly in `docs/`, not in subdirectories |
| `docs/**/*.pdf` | PDFs at any depth under `docs/` |
| `!keep.log` | Re-include a file a previous rule ignored |

```bash
git check-ignore -v dist/app.js        # .gitignore:2:dist/    dist/app.js
git status --ignored --short           # list ignored files with !!
git rm --cached secrets.env            # stop tracking a file, keep it on disk
git ls-files -ci --exclude-standard    # tracked files that an ignore rule would now hide
```

Two rules surprise people, and [examples/02-everyday/ignore-and-attributes.sh](examples/02-everyday/ignore-and-attributes.sh) checks both: a negation cannot re-include a file whose **parent directory** is ignored, because Git never descends into `dist/`; and adding `*.log` does nothing for a log file that is already tracked until you `git rm --cached` it.

`.gitattributes` controls how Git treats paths: line endings, binary detection, diff drivers, merge drivers and export rules.

```gitattributes
# Normalise every text file to LF in the repository and in working trees
* text=auto eol=lf

# Windows-only scripts need CRLF on disk
*.bat text eol=crlf
*.cmd text eol=crlf

# Never diff or merge these as text
*.png binary
*.zip binary

# Lockfiles: no huge diffs; keep our side in conflicts (needs: git config merge.ours.driver true)
package-lock.json -diff merge=ours

# Large files tracked by Git LFS
*.psd filter=lfs diff=lfs merge=lfs -text

# Keep these out of "git archive" release tarballs
/examples export-ignore
```

```bash
git ls-files --eol                  # i/lf w/crlf attr/text=auto eol=lf  per file
git check-attr -a -- logo.png       # every attribute that applies
git add --renormalize .             # rewrite the index after changing eol rules
```

The example commits a file written with CRLF and confirms that the stored blob contains no carriage returns, which is the whole point of `text=auto eol=lf`.

### 2.7 Looking Back: `log`, `show` and Revision Syntax

Every history command takes revisions. Learn the syntax once and it works in `log`, `diff`, `show`, `rebase`, `cherry-pick` and `rev-list`.

```mermaid
gitGraph
    commit id: "A"
    commit id: "B"
    branch topic
    checkout topic
    commit id: "T1"
    commit id: "T2"
    checkout main
    commit id: "C"
    merge topic id: "M"
```

| Syntax | In the graph above (from `M`) | Meaning |
| --- | --- | --- |
| `HEAD^` or `HEAD^1` | `C` | First parent |
| `HEAD^2` | `T2` | Second parent of a merge |
| `HEAD~2` | `B` | First parent, twice |
| `HEAD^2~1` | `T1` | Operators chain left to right |
| `main..topic` | `T1`, `T2` | Reachable from `topic`, not from `main` |
| `topic..main` (before the merge) | `C` | The reverse direction |
| `main...topic` (before the merge) | `C`, `T1`, `T2` | Symmetric difference |
| `:/fix login` | newest commit whose message matches | Search by message |
| `main@{yesterday}` | where `main` was yesterday, from the reflog | Time-based, local only |
| `v1.0.0^{commit}` | the commit a tag points to | Peel a tag |
| `HEAD:src/app.sh` | the blob at that path | Object at a path |

[examples/02-everyday/revisions.sh](examples/02-everyday/revisions.sh) builds this exact graph and asserts every row. The log options you will actually use:

```bash
git log --oneline --graph --decorate --all     # the whole graph, one line per commit
git log -p -- src/api.sh                       # patches touching one path
git log --follow -- src/new-name.sh            # continue past a rename
git log --since="2 weeks" --author="Ada"       # time and author filters
git log --grep="timeout" -i                    # search messages
git log --first-parent main                    # only commits made on main or merged into it
git log --no-merges main..feature              # what a branch adds, without merges
git log --format='%h %an %ar %s'               # custom format
git show HEAD~1 --stat                         # one commit with a file summary
git show v1.0.0:CHANGELOG.md                   # a file as it was at a tag
git shortlog -sn --no-merges                   # commits per author
```

`--first-parent` is worth remembering: on a branch that receives merges it shows one line per merged pull request, which is the release history most people actually want.

### 2.8 Aliases and Productivity Settings

Aliases are configuration entries under `[alias]`. A leading `!` runs a shell command instead of a Git subcommand.

```ini
[alias]
    st   = status -sb
    co   = switch
    br   = branch -vv
    unstage = restore --staged
    last = log -1 --stat
    lg   = log --graph --pretty=format:'%C(red)%h%C(reset) -%C(yellow)%d%C(reset) %s %C(green)(%cr) %C(bold blue)<%an>%C(reset)' --abbrev-commit
    amend = commit --amend --no-edit
    fixup = "!f() { git commit --fixup=\"$1\" && GIT_SEQUENCE_EDITOR=: git rebase -i --autosquash \"$1\"~1; }; f"
    gone = "!git fetch -p && git for-each-ref --format='%(refname:short) %(upstream:track)' refs/heads | awk '$2 == \"[gone]\" {print $1}'"
```

```bash
git config --global alias.st "status -sb"
git config --global --get-regexp '^alias\.'     # list aliases
git st                                           # runs "git status -sb"
```

`git gone` lists local branches whose upstream was deleted after a merge; pipe it to `xargs git branch -d` to clean up. Keep aliases for things you type often, and write a script in `examples/`-style when an alias grows past one line: it can be tested and shellchecked.

### 2.9 Pitfalls

| Pitfall | Symptom | Fix |
| --- | --- | --- |
| Committing after staging, then editing again | The commit lacks your latest change; `git status` still shows `" M"` | Check `git diff --staged` before `git commit`, or use `git commit -v`. |
| `git add .` from a subdirectory | Changes elsewhere in the repo are not staged | Use `git add -A` for the whole repository, or run from the root. |
| `git commit -a` with new files | New files are silently left out | `-a` only stages tracked files; `git add` new files first. |
| Adding `node_modules/` to `.gitignore` after committing it | It still shows up as modified | `git rm -r --cached node_modules && git commit`. |
| Negating a file inside an ignored directory | `!dist/keep.js` has no effect | Ignore `dist/*` instead of `dist/`, then negate the file. |
| Mixed line endings | Whole-file diffs, `warning: CRLF will be replaced by LF` | Add `.gitattributes`, run `git add --renormalize .`, commit once. |
| Amending a pushed commit | `! [rejected] main -> main (non-fast-forward)` on the next push | Only amend unpushed commits; otherwise add a new commit or coordinate a `--force-with-lease`. |
| Relying on client hooks for policy | A teammate commits with `--no-verify` and the rule is broken | Repeat the check in CI or a server-side hook. |
| `main..feature` vs `main...feature` mixed up in `diff` | A pull request diff includes changes from main | In `git diff`, use three dots to diff against the merge base. |

### 2.10 Best Practices

- Run `git status` before and after every command that changes state: it is the cheapest way to avoid committing the wrong thing.
- Stage with `git add -p` by default: you review your own diff hunk by hunk before anyone else does.
- Keep commits atomic and passing: `bisect`, `revert` and `cherry-pick` all assume one commit is one coherent change.
- Write the subject in the imperative and under 72 characters: it reads as "this commit will ...", fits in `--oneline` and in host UIs.
- Explain why in the body: the diff already shows what changed, and the reason is the part that gets lost.
- Commit `.gitignore` and `.gitattributes` in the first commit: retrofitting them means a renormalisation commit and a noisy history.
- Use `--first-parent` and `main...feature` deliberately: they answer "what shipped" and "what does this branch add".

### 2.11 Hands-on Exercise

Start from a working tree where one file, `calc.sh`, contains three unrelated changes: a bug fix in `div` (reject division by zero), a new `mul` function, and a stray `echo "DEBUG loaded"` line. Produce **two** commits and no others:

1. `fix: reject division by zero` containing only the `div` change.
2. `feat: add mul` containing only `mul`.

The debug line must never reach history, both messages must pass the commit-msg validator, and each commit must work when checked out on its own.

Expected result:

```text
$ git log --oneline -3
<id> feat: add mul
<id> fix: reject division by zero
<id> feat: add calculator
$ git show HEAD:calc.sh | grep -c DEBUG
0
$ git status --porcelain
(no output)
```

Interactively you would use `git add -p` and the `e` (edit hunk) key. The scripted solution in [examples/02-everyday/exercise-atomic-commits.sh](examples/02-everyday/exercise-atomic-commits.sh) writes the desired index version directly with `git update-index --cacheinfo`, which is what `add -p` does under the hood.

[Back to top ⤴️](#-table-of-contents)

---

## 3. Stage 3: Branching, Merging & Rebasing

Branches are where Git's data model pays off: they cost nothing, and combining them is a graph operation on commits you already have. This stage assumes Stages 1 and 2. Afterwards you can choose between merge, rebase, squash and cherry-pick for a given situation, resolve conflicts with full context, reuse resolutions, and clean up a branch's history before review without losing work.

```mermaid
flowchart TD
    Q{"How should this branch reach main?"} -->|"keep true history, many authors"| M["merge --no-ff"]
    Q -->|"linear history, branch is mine"| R["rebase onto main, then fast-forward"]
    Q -->|"one commit per pull request"| S["squash merge"]
    Q -->|"only one fix is needed elsewhere"| C["cherry-pick -x"]
    R --> I["rebase -i --autosquash to tidy first"]
    M --> K["conflicts? zdiff3 + rerere"]
    R --> K
```

### 3.1 Branches Are Movable Pointers

A branch is a ref under `refs/heads/` that holds one commit id. Committing on a branch writes a new commit whose parent is the old tip, then moves the ref. Nothing is copied, so creating a thousand branches costs a thousand tiny refs.

```bash
git branch                          # local branches; * marks the current one
git branch -vv                      # with tip subject and upstream status
git branch feature/payments         # create at HEAD
git branch hotfix v1.4.0            # create at any commit or tag
git branch -m old-name new-name     # rename (updates the reflog too)
git branch -d feature/payments      # delete if merged into HEAD or its upstream
git branch -D feature/payments      # delete regardless
git branch --merged main            # branches whose tips main already contains
git branch --no-merged main         # branches with unmerged work
git branch --sort=-committerdate    # most recently active first
```

```mermaid
gitGraph
    commit id: "A"
    commit id: "B"
    branch feature
    checkout feature
    commit id: "F1"
    commit id: "F2"
    checkout main
    commit id: "C"
```

In this graph `main` points at `C` and `feature` at `F2`; both share `A` and `B`. "Which branch is a commit on?" has no stored answer: it is computed as "which branch tips can reach this commit", via `git branch --contains <id>`. That is why deleting a branch can make commits unreachable, and why the reflog matters.

### 3.2 Switching Branches with `switch` and Restoring Files with `restore`

```bash
git switch feature                 # move HEAD to an existing branch
git switch -c fix/login            # create from HEAD and switch
git switch -c fix/login origin/main  # create from another start point
git switch -                       # back to the previous branch
git switch --detach v1.4.0         # inspect a tag without a branch
git switch -C feature origin/feature   # reset or create feature at that point

git restore app.conf               # discard unstaged edits (from the index)
git restore --staged app.conf      # unstage (index from HEAD), keep the edits
git restore --source=main~3 app.conf   # take a file from any commit
```

`git switch` refuses to run when an uncommitted change would be overwritten by the target branch, and prints `error: Your local changes to the following files would be overwritten by checkout`. Commit, stash (`git stash push`), or carry the change with `git switch --merge`, which performs a three-way merge of your edits into the target.

| Old `checkout` form | Modern equivalent |
| --- | --- |
| `git checkout feature` | `git switch feature` |
| `git checkout -b x` | `git switch -c x` |
| `git checkout <tag>` | `git switch --detach <tag>` |
| `git checkout -- file` | `git restore file` |
| `git checkout main -- file` | `git restore --source=main --staged --worktree file` |
| `git checkout --ours file` (during a conflict) | `git restore --ours file` or `git checkout --ours file` |

### 3.3 Fast-Forward and Three-Way Merges

`git merge X` integrates X into the current branch. What happens depends on the graph:

- **Fast-forward**: the current branch is an ancestor of X. No new commit is needed, so the branch pointer slides forward to X.
- **Three-way merge**: both sides have new commits. Git finds their **merge base** (the best common ancestor), computes base→ours and base→theirs, applies both, and records a **merge commit** with two parents.

```mermaid
gitGraph
    commit id: "base"
    branch feature
    checkout feature
    commit id: "F1"
    commit id: "F2"
    checkout main
    commit id: "M1"
    merge feature id: "merge commit"
    commit id: "after"
```

```bash
git merge feature                 # fast-forward if possible, otherwise a merge commit
git merge --ff-only feature       # fail instead of creating a merge commit
git merge --no-ff feature         # always create a merge commit, even if ff is possible
git merge --squash feature        # stage the combined change; you commit it yourself
git merge-base main feature       # the common ancestor Git will use
git merge-base --is-ancestor A B  # exit 0 if A is reachable from B
git merge --abort                 # back to the pre-merge state
```

| Merge style | History shape | Branch shows as merged? | Good for |
| --- | --- | --- | --- |
| fast-forward | Linear; no trace that a branch existed | Yes | Small changes rebased onto main |
| `--no-ff` | A merge commit groups the branch's commits | Yes | Features whose commits should stay grouped; `--first-parent` reads as a list of features |
| `--squash` | One ordinary commit on main | **No** (`git branch -d` refuses) | One commit per pull request, when branch history is noise |
| rebase then ff | Linear, every commit kept | Yes | Teams that want linear history with granular commits |

[examples/03-branching/merge-types.sh](examples/03-branching/merge-types.sh) asserts the parent count for each style and shows why a squash-merged branch needs `git branch -D`: no commit on main has the branch tip as an ancestor.

**The ort strategy.** Since 2.34 the default merge backend is `ort` ("ostensibly recursive's twin"). It produces the same results as the old `recursive` backend in the common case, handles renames far faster, and computes the whole merge in memory before it touches the index or the working tree. Useful options:

```bash
git merge -X ours feature        # on conflicting hunks only, prefer our side
git merge -X theirs feature      # on conflicting hunks only, prefer their side
git merge -s ours old-branch     # record a merge but keep our tree entirely (marks history as merged)
git merge -X ignore-space-change feature
git merge -X find-renames=40% feature   # lower the rename similarity threshold
```

`-X ours` (strategy option) and `-s ours` (strategy) are different: the first only resolves conflicting hunks in our favour and still takes their non-conflicting changes, the second throws away everything from the other branch.

### 3.4 Resolving Conflicts

A conflict happens when both sides changed the same region relative to the merge base, or when one side deleted or renamed a file the other modified. Git stops, writes markers into the file, and keeps three versions of the path in the index.

```mermaid
sequenceDiagram
    participant You
    participant Git
    participant Index
    You->>Git: git merge feature
    Git->>Index: stage 1 base, stage 2 ours, stage 3 theirs
    Git-->>You: CONFLICT (content), exit status 1
    You->>You: edit file, remove markers
    You->>Index: git add file (collapses to stage 0)
    You->>Git: git commit or git merge --continue
    Git-->>You: merge commit with two parents
```

With `merge.conflictStyle zdiff3` the markers show the common ancestor, so you can see what each side intended:

```text
<<<<<<< HEAD
port=4000
||||||| 1a2b3c4
port=3000
=======
port=8080
>>>>>>> feature
```

Read it as: the base said 3000, we changed it to 4000, they changed it to 8080. Without the middle section you would only see two numbers and have to guess which one was the original.

```bash
git status                              # "both modified: server.conf"
git diff --name-only --diff-filter=U    # just the conflicted paths
git ls-files -u                         # the three index stages per path
git show :1:server.conf                 # base version
git show :2:server.conf                 # ours
git show :3:server.conf                 # theirs
git checkout --theirs server.conf       # take their whole file (or --ours)
git checkout -m server.conf             # recreate the markers if you made a mess
git mergetool                           # open a configured three-way tool
git add server.conf && git merge --continue
git log --merge -p server.conf          # commits on both sides that touched the file
```

**Ours and theirs flip during a rebase.** In a merge, "ours" is the branch you are on. In a rebase, Git checks out the upstream and replays your commits onto it, so "ours" is the upstream and "theirs" is your commit being replayed. Read the marker labels rather than trusting the words.

| Conflict type | Status shows | Typical resolution |
| --- | --- | --- |
| Content | `both modified` | Edit, keep both intents, `git add` |
| Modify/delete | `deleted by them` / `deleted by us` | `git rm path` to accept the delete, or `git add path` to keep it |
| Rename/rename | `added by us` and `added by them` under two names | Pick a name, `git rm` the other |
| Add/add | `both added` | Merge the two new files by hand |
| Binary | `both modified`, no markers | `git checkout --ours` or `--theirs`; binary files cannot be merged line by line |

### 3.5 Reusing Resolutions with `rerere`

`rerere` ("reuse recorded resolution") remembers how you resolved a conflict. When Git meets the same conflicting hunks again, it applies your earlier resolution automatically. This matters when you rebase a long-lived branch repeatedly, or test-merge a branch into an integration branch, throw the merge away, and merge for real later.

```mermaid
flowchart LR
    C1["conflict appears"] --> PRE["rerere saves the preimage, keyed by a hash of the conflict"]
    PRE --> FIX["you resolve and commit"]
    FIX --> POST["rerere saves the postimage in .git/rr-cache"]
    POST --> C2["same conflict appears again"]
    C2 --> AUTO["rerere writes the recorded resolution into the file"]
    AUTO --> ADD["you review and git add, or rerere.autoUpdate stages it"]
```

```bash
git config --global rerere.enabled true
git config --global rerere.autoUpdate true   # also stage auto-resolved files
git rerere status        # paths rerere is tracking in the current conflict
git rerere diff          # what the recorded resolution changes
git rerere forget path   # drop a bad recorded resolution for this path
```

[examples/03-branching/conflicts-and-rerere.sh](examples/03-branching/conflicts-and-rerere.sh) resolves a conflict once, resets the merge away, merges again, and asserts the message `Resolved 'greet.txt' using previous resolution`. Note that without `rerere.autoUpdate` the path stays unmerged until you `git add` it, which gives you a chance to review the replayed resolution.

### 3.6 Rebasing: Replaying Commits on a New Base

`git rebase main` (run on `feature`) finds the commits in `main..feature`, checks out `main`, and re-applies each commit as a new commit. The patches are the same, the parents differ, so every replayed commit gets a **new id**.

Before the rebase the graph is the one in section 3.1: `feature` forked at `B` and `main` moved on to `C`. After `git rebase main` it looks like this:

```mermaid
gitGraph
    commit id: "A"
    commit id: "B"
    commit id: "C"
    branch feature
    checkout feature
    commit id: "F1 (new id)"
    commit id: "F2 (new id)"
```

The original `F1` and `F2` still exist, but only the reflog and `ORIG_HEAD` point at them. [examples/03-branching/rebase.sh](examples/03-branching/rebase.sh) shows the ids change while `git patch-id` (a hash of the diff itself) stays the same.

```bash
git switch feature && git rebase main        # replay feature onto main
git rebase main feature                       # the same, without switching first
git rebase --onto main old-base feature       # move only commits after old-base
git rebase --continue                         # after resolving a stop
git rebase --skip                             # drop the commit that stopped
git rebase --abort                            # return to the pre-rebase state
git rebase -i main                            # edit the todo list (section 3.7)
git rebase --rebase-merges main               # keep merge commits inside the branch
git pull --rebase                             # fetch, then rebase local commits onto the upstream
git range-diff ORIG_HEAD...HEAD               # compare the old and new versions of the series
```

`--onto` is the tool for "my branch was built on another feature branch that has now been squash-merged": `git rebase --onto main feature-a feature-b` takes only the commits after `feature-a` and replays them onto `main`, leaving the duplicated `feature-a` commits behind.

| | Merge | Rebase |
| --- | --- | --- |
| Rewrites existing commits | No | Yes, every replayed commit gets a new id |
| History shape | True topology, merge commits | Linear |
| Conflict resolution | Once, in the merge commit | Possibly once per replayed commit |
| Safe on shared branches | Yes | No, others' clones diverge |
| `git bisect` | Works, can land on merge commits | Works on a straight line |
| Who did what, when | Preserved exactly | Committer dates change; author dates kept |

**The rule that matters:** rebase commits only you have. Rebasing a branch other people have fetched gives them commits that no longer exist upstream; their next pull duplicates or conflicts with your rewritten versions. The last block of the rebase example clones the repository, rewrites a commit, and shows that the clone's tip is no longer an ancestor, so a push would need `--force-with-lease` (Stage 4).

### 3.7 Interactive Rebase, Autosquash and Stacked Branches

`git rebase -i <base>` opens a todo list of the commits in `<base>..HEAD`, oldest first. Edit the verbs, save, and Git executes the list top to bottom.

```text
pick a1b2c3d feat(user): add user model
pick e4f5a6b chore: temporary debug output
pick 7c8d9e0 feat(user): add user controller
pick 1f2e3d4 fixup! feat(user): add user model
```

| Verb | Effect |
| --- | --- |
| `pick` | Keep the commit as is |
| `reword` | Keep the change, edit the message |
| `edit` | Stop after applying it so you can amend or split it |
| `squash` | Meld into the previous commit and combine messages |
| `fixup` | Meld into the previous commit and keep the previous message (`fixup -C` keeps this one's) |
| `drop` | Remove the commit |
| `exec <cmd>` | Run a shell command; the rebase stops if it fails |
| `break` | Stop here; `git rebase --continue` resumes |
| `update-ref refs/heads/x` | Move branch `x` to this point (written by `--update-refs`) |

**Autosquash** removes the manual reordering. Create fixups as you address review comments, then let Git fold them in:

```bash
git commit --fixup=a1b2c3d                    # subject: "fixup! feat(user): add user model"
git commit --fixup=amend:a1b2c3d              # also replace the message
git rebase -i --autosquash main               # fixups are moved and marked automatically
git config --global rebase.autoSquash true    # do it on every rebase -i
```

The todo list is just a file, so scripts and CI can edit it without a human. [examples/03-branching/interactive-rebase.sh](examples/03-branching/interactive-rebase.sh) does all four operations non-interactively:

```bash
GIT_SEQUENCE_EDITOR=: git rebase -i --autosquash main                     # accept the list as generated
GIT_SEQUENCE_EDITOR="sed -i -e '/temporary debug/s/^pick/drop/'" git rebase -i main
GIT_SEQUENCE_EDITOR="sed -i -e '/user controller/s/^pick/reword/'" \
  GIT_EDITOR="sed -i -e '1s/.*/feat(user): add REST controller for users/'" git rebase -i main
git rebase -i --exec "bash examples/run-all.sh" main                     # test every commit
```

| Line / API | Role | What happens at runtime |
| :--- | :--- | :--- |
| `GIT_SEQUENCE_EDITOR` | Editor for the todo list only | Git writes `.git/rebase-merge/git-rebase-todo` and runs this command on it |
| `:` | Shell no-op | Leaves the generated list untouched, so autosquash's ordering is used as is |
| `sed -i -e '/pattern/s/^pick/drop/'` | Scripted edit | Changes the verb on matching lines before Git reads the list back |
| `GIT_EDITOR` | Editor for commit messages | Used by `reword`, `squash` and `edit` when they need a new message |
| `--exec` | Insert `exec` after every pick | Stops on the first commit where the command fails, so every commit is proven to pass |

**Stacked branches.** When `part-2` is built on `part-1`, a plain rebase of `part-2` leaves `part-1` behind on the old commits. `--update-refs` (2.38+) adds `update-ref` lines to the todo list so every branch inside the range moves with it:

```bash
git switch part-2
git rebase --update-refs main     # part-1 and part-2 both land on the new main
git config --global rebase.updateRefs true
```

Splitting one commit into two is an `edit` stop plus a soft reset:

```bash
git rebase -i main                 # mark the commit "edit"
git reset HEAD~1                   # undo the commit, keep its changes unstaged
git add -p && git commit -m "feat(auth): add token validation"
git add -A && git commit -m "test(auth): cover token validation"
git rebase --continue
```

Masterclass M1 goes further: reordering, splitting by hunk, and recovering when a rebase goes wrong.

### 3.8 Cherry-Picking

`git cherry-pick <commit>` applies the change one commit introduced (its diff against its parent) on top of `HEAD`, creating a new commit. Use it to backport a fix to a release branch or to rescue one commit from an abandoned branch.

```bash
git switch release/1.x
git cherry-pick -x 8a3f2b1            # -x appends "(cherry picked from commit 8a3f2b1...)"
git cherry-pick A..B                  # every commit after A up to B
git cherry-pick -n A B                # apply both, stage, do not commit
git cherry-pick -m 1 <merge-commit>   # pick a merge, relative to its first parent
git cherry-pick --abort               # or --continue / --skip after a conflict
git cherry -v release/1.x main        # "-" already applied upstream, "+" missing
```

```mermaid
gitGraph
    commit id: "v1"
    branch release
    checkout main
    commit id: "big feature"
    commit id: "fix parser"
    checkout release
    cherry-pick id: "fix parser"
```

[examples/03-branching/cherry-pick.sh](examples/03-branching/cherry-pick.sh) backports a fix without the unrelated feature, checks the `-x` trailer, and shows that `git cherry` recognises the backport as already applied because it compares patch-ids, not commit ids. That is also why a later merge of `main` into `release` does not conflict on the same fix: the change is already there.

Cherry-picking is a copy, not a link. If the same fix is picked to five branches you have five commits to keep in sync. Prefer fixing on the oldest supported branch and merging forward when your release process allows it.

### 3.9 Choosing an Integration Strategy

| Situation | Use | Why |
| --- | --- | --- |
| Your own branch, team wants linear history | `git rebase main`, then `git merge --ff-only` | Linear history, each commit kept and individually revertable |
| Shared feature branch with several authors | `git merge main` into it, `--no-ff` into main | Never rewrites what others have |
| Pull requests whose individual commits are noise | Squash merge | One revertable commit per change; delete the branch with `-D` afterwards |
| One fix needed on an older release | `git cherry-pick -x` | Takes the change without the rest of the branch |
| Branch built on a branch that was squash-merged | `git rebase --onto main old-parent` | Drops the duplicated commits |
| Long-lived branch rebased repeatedly | rebase with `rerere.enabled` | Each conflict is resolved once |
| Preparing a branch for review | `git rebase -i --autosquash main` | Review comments become fixups and disappear before merge |

Whatever the team picks, set it in the host (allowed merge methods, required linear history) so it does not depend on individual habits.

### 3.10 Pitfalls

| Pitfall | Symptom | Fix |
| --- | --- | --- |
| Rebasing a branch others have pulled | Teammates see duplicated commits or conflicts on their next pull | Only rebase private branches; on shared ones merge instead. Repair with `git pull --rebase`, which drops already-applied patches. |
| Deleting a branch after a squash merge with `-d` | `error: The branch 'x' is not fully merged.` | Expected: the squash commit is not an ancestor link. Check the PR is merged, then `git branch -D`. |
| `git merge` with uncommitted changes | `error: Your local changes to the following files would be overwritten by merge` | Commit or `git stash push` first; never merge into a dirty tree. |
| Trusting "ours" and "theirs" during a rebase | The wrong side is kept | In a rebase "ours" is the upstream; read the marker labels or use `:2:`/`:3:` explicitly. |
| Committing a file that still contains markers | Build breaks with `<<<<<<<` in source | `git diff --check` before committing; add a pre-commit hook that greps for markers. |
| `-X theirs` when `-s ours` semantics were meant (or the reverse) | Changes from one side silently vanish or survive | `-X` only affects conflicting hunks; `-s ours` discards the other side completely. |
| A rebase stops and you start new work | Later `git status` says `interactive rebase in progress` and commits land mid-rebase | Finish with `--continue` or `--abort` before doing anything else. |
| `--onto` arguments in the wrong order | Many unexpected commits replayed, or none | The form is `git rebase --onto <new-base> <old-base> <branch>`; check with `git log --oneline old-base..branch` first. |
| Forgetting `-x` on backports | Nobody can trace which commit a release fix came from | Always `cherry-pick -x` onto release branches. |

### 3.11 Best Practices

- Integrate often: a branch that is rebased or merged daily has small conflicts; one that waits a month has large ones.
- Set `merge.conflictStyle zdiff3` and `rerere.enabled true` everywhere: the first shows intent, the second removes repeated work.
- Use `git merge --ff-only` when you expect a fast-forward: it fails loudly instead of creating a surprise merge commit.
- Make fixups with `--fixup` during review and `--autosquash` before merge: reviewers see small follow-ups, history gets clean commits.
- Run the tests on every commit of a rewritten series with `rebase -i --exec`: a linear history is only useful for bisect if every commit builds.
- Compare a rewritten series with `git range-diff`: it shows exactly what a rebase changed, commit by commit.
- Keep branch names prefixed (`feat/`, `fix/`, `release/`): hosts, CI rules and `git branch --list 'fix/*'` can then act on them.

### 3.12 Hands-on Exercise

You have a `feature` branch with three commits: `feat: add retries` (edits `settings.ini`), `feat: add client`, and a `fixup!` for the client commit. Meanwhile `main` received `perf: raise timeout`, which also edits `settings.ini`. Produce:

1. `feature` rebased onto `main` in a single `rebase -i --autosquash` run.
2. The one real conflict resolved so `settings.ini` keeps **both** `timeout=60` and `retries=3`.
3. Exactly two commits in `main..feature`, with the fixup folded into the client commit.
4. `main` fast-forwarded to `feature` with `git merge --ff-only`.

Expected result:

```text
$ git log --oneline main~3..main
<id> feat: add client
<id> feat: add retries
<id> perf: raise timeout
$ git show main:settings.ini
timeout=60
retries=3
```

Solution: [examples/03-branching/exercise-stacked-rebase.sh](examples/03-branching/exercise-stacked-rebase.sh).

[Back to top ⤴️](#-table-of-contents)

---

## 4. Stage 4: Remotes, Collaboration & Team Workflows

A remote is another repository you exchange commits with. This stage covers how local and remote branches relate, how to integrate other people's work without surprises, and the branching models teams build on top. It assumes Stage 3.

```mermaid
flowchart LR
    subgraph Local["Your clone"]
        M["main"] -->|"upstream"| OM["origin/main (remote-tracking)"]
    end
    subgraph Remote["origin"]
        RM["main"]
    end
    RM -->|"git fetch updates"| OM
    M -->|"git push updates"| RM
    OM -->|"git merge / git rebase"| M
```

### 4.1 Managing Remotes

```bash
git remote -v                                              # names and fetch/push URLs
git remote add upstream https://github.com/original-owner/project.git
git remote set-url origin git@github.com:TheLearningHubOrg/learn-git.git
git remote rename upstream source
git remote remove source
git remote show origin                                     # branches, tracking and stale refs
git remote prune origin                                    # drop refs for deleted remote branches
```

A fork workflow usually has two remotes: `origin` (your fork, which you push to) and `upstream` (the original, which you only fetch from). Setting a dummy push URL on `upstream` (`git remote set-url --push upstream no-push`) makes an accidental push there fail immediately.

### 4.2 Remote-Tracking Branches and Upstream Configuration

`refs/remotes/origin/main` is a **remote-tracking branch**: your local record of where `main` was on `origin` the last time you fetched. You never commit to it; `git fetch` moves it. A local branch can have an **upstream**, stored in `.git/config` as `branch.<name>.remote` and `branch.<name>.merge`, which gives `git pull`, `git push` and `git status` their defaults.

```bash
git branch -u origin/main main         # set the upstream of main
git push -u origin feature/auth        # push and set the upstream in one step
git config --global push.autoSetupRemote true   # make plain "git push" do that for new branches
git branch -vv                         # [origin/main: ahead 1, behind 2]
git rev-list --left-right --count main...origin/main   # prints "1 2" (tab-separated): ahead 1, behind 2
git status -sb                         # ## main...origin/main [ahead 1, behind 2]
```

The ahead/behind numbers are only as fresh as your last fetch. `git status` saying "up to date" means up to date with your copy of `origin/main`, not with the server.

### 4.3 Fetching vs Pulling

- `git fetch` downloads new commits, branches and tags into the object store and moves remote-tracking branches. It **never** changes your local branches, index or working tree.
- `git pull` is `git fetch` followed by integrating the upstream into the current branch, with a merge by default or a rebase when `pull.rebase` is set.

```mermaid
sequenceDiagram
    participant W as Working tree and main
    participant T as origin/main
    participant R as origin
    W->>R: git fetch
    R-->>T: new commits, origin/main moves
    Note over W: main unchanged
    W->>T: git merge origin/main or git rebase origin/main
    Note over W,T: git pull = fetch + one of these
```

```bash
git fetch origin                     # update every origin/* ref
git fetch --all --prune              # every remote, delete stale remote-tracking refs
git log --oneline main..origin/main  # what you are about to pull
git pull --rebase origin main        # fetch, then replay local commits on top
git pull --ff-only                   # only fast-forward; fail if you have local commits
```

Pick one pull policy and configure it, because current Git refuses to guess when branches have diverged (`fatal: Need to specify how to reconcile divergent branches`): `pull.rebase true` for linear private branches, or `pull.ff only` if you prefer to integrate explicitly.

### 4.4 Pushing Safely with `--force-with-lease`

A push is rejected as `non-fast-forward` when the remote branch has commits your local branch does not contain. After a rebase or amend of your own branch that rejection is expected, and you must force the push. Plain `--force` overwrites whatever is on the server, including commits a teammate pushed after your last fetch.

```bash
git push --force-with-lease origin feature/auth
git push --force-with-lease=feature/auth:3f2a1bc origin feature/auth   # expect exactly this remote id
git push --force-if-includes --force-with-lease                        # also require that you integrated it
```

`--force-with-lease` only replaces the remote branch if it still points where your `origin/feature/auth` says it does. If someone pushed in the meantime, the push is rejected and nothing is lost. A background `git fetch` (from an IDE, for example) updates `origin/*` without you looking at the new commits, which silently renews the lease; `--force-if-includes` closes that gap by also checking that the remote tip is in your branch's reflog.

### 4.5 Branching Strategies: GitHub Flow, Git Flow and Trunk-Based Development

**GitHub Flow** suits teams that deploy continuously: `main` is always deployable, every change is a short-lived branch and a pull request, and merging means deploying.

```mermaid
gitGraph
    commit id: "deployed"
    branch feature-user-profile
    checkout feature-user-profile
    commit id: "profile model"
    commit id: "profile page"
    checkout main
    merge feature-user-profile id: "PR merged, deploy"
    branch fix-avatar
    checkout fix-avatar
    commit id: "fix avatar size"
    checkout main
    merge fix-avatar id: "PR merged, deploy again"
```

1. Anything in `main` is deployable.
2. Branch from `main` with a descriptive name (`feat/`, `fix/`).
3. Commit locally and push regularly.
4. Open a pull request early for feedback.
5. Merge after CI passes and review approves.
6. Deploy straight after merging.

**Git Flow** (Vincent Driessen, 2010) suits software shipped as numbered releases that must be supported in parallel, such as mobile apps and on-premise products:

```mermaid
gitGraph
    commit id: "1.0" tag: "v1.0"
    branch develop
    checkout develop
    commit id: "dev work"
    branch feature-search
    checkout feature-search
    commit id: "search"
    checkout develop
    merge feature-search
    branch release-1.1
    checkout release-1.1
    commit id: "stabilise"
    checkout main
    merge release-1.1 tag: "v1.1"
    checkout develop
    merge release-1.1
```

| Branch | Created from | Merged into | Lifetime |
| --- | --- | --- | --- |
| `main` | n/a | n/a | Permanent; every commit is a tagged release |
| `develop` | `main` | n/a | Permanent integration branch |
| `feature/*` | `develop` | `develop` | Until the feature is done |
| `release/*` | `develop` | `main` and `develop` | Stabilisation of one release |
| `hotfix/*` | `main` | `main` and `develop` | One urgent production fix |

**Trunk-based development** has everyone integrate into `main` (the trunk) at least daily, with branches that live hours rather than weeks. Unfinished work ships disabled behind feature flags. It removes long-lived branches and the large merges they cause, but it depends on fast, reliable CI and on reviewing small changes quickly.

| | GitHub Flow | Git Flow | Trunk-based |
| --- | --- | --- | --- |
| Long-lived branches | `main` | `main`, `develop`, release branches | `main` (plus short release branches if needed) |
| Release cadence | Every merge | Scheduled versions | Continuous, or cut from trunk |
| Supports several versions in production | No | Yes | With release branches |
| Merge pain | Low | High on long features | Lowest |
| Needs feature flags | Sometimes | Rarely | Yes |

### 4.6 Pull Requests and Code Review Etiquette

1. **Keep pull requests small.** Reviewers find more problems in a few hundred changed lines than in a few thousand, and small changes merge before they conflict.
2. **Review your own diff first.** Read it on the host before requesting review; most typos and leftover debug lines are caught this way.
3. **Explain why in the description.** Say what problem it solves, which alternatives you rejected and how you tested it; add screenshots for UI changes.
4. **Comment on the code, not the person.** Suggest a concrete alternative instead of a general complaint, and mark optional suggestions as such.
5. **Address review with fixup commits**, then autosquash before merge (section 3.7), so reviewers can see exactly what changed since their last pass.

### 4.7 Pitfalls

| Pitfall | Symptom | Fix |
| --- | --- | --- |
| Pushing after a rebase without force | `! [rejected] feature -> feature (non-fast-forward)` | Expected after rewriting your own branch: `git push --force-with-lease`. |
| Using `--force` on a shared branch | A teammate's commits disappear from the remote | Use `--force-with-lease` (and `--force-if-includes`); protect shared branches on the host. |
| Trusting `git status` without fetching | "Your branch is up to date" while the server has new commits | `git fetch` first; status compares with your last-fetched `origin/*`. |
| Stale remote-tracking branches | `git branch -r` lists branches deleted months ago | `git fetch --prune` or `fetch.prune true`. |
| Pulling with no policy configured | `fatal: Need to specify how to reconcile divergent branches` | Set `pull.rebase true` or `pull.ff only` once. |

### 4.8 Best Practices

- Fetch before you decide anything: ahead/behind counts and diffs against `origin/*` are only as current as your last fetch.
- Use `--force-with-lease` every time you force: it costs nothing and prevents overwriting someone else's push.
- Protect `main` on the host (required reviews, required checks, no force pushes): policy belongs on the server, not in habits.
- Choose a branching model that matches how you release, and write it down in the repository.

[Back to top ⤴️](#-table-of-contents)

---

## 5. Stage 5: Undoing Changes, Recovery & History Investigation

Almost nothing in Git is lost immediately. This stage covers how to undo at each of the three trees, how to undo safely once a commit is public, how the reflog keeps you safe, and how to find out when and why a line changed. It assumes Stages 1-3.

```mermaid
flowchart TD
    Q{"What do you want to undo?"} -->|"edits not staged"| R1["git restore file"]
    Q -->|"something staged"| R2["git restore --staged file"]
    Q -->|"local commits, not pushed"| R3["git reset --soft / --mixed / --hard"]
    Q -->|"commits already pushed"| R4["git revert"]
    Q -->|"untracked junk"| R5["git clean -nd, then -fd"]
    Q -->|"I ran reset --hard or deleted a branch"| R6["git reflog, then branch or reset"]
```

### 5.1 Discarding Changes with `git restore`

`git restore` (2.23+) copies file content between the trees: by default from the index into the working tree, with `--staged` from `HEAD` into the index, and with `--source` from any commit.

```bash
git restore src/app.sh                   # discard unstaged edits to one file
git restore .                            # discard all unstaged edits
git restore --staged src/app.sh          # unstage, keep the edit on disk
git restore --source=main src/config.sh  # take the file from another branch
git restore --source=HEAD --staged --worktree src/app.sh   # both index and disk back to HEAD
git restore -p src/app.sh                # discard hunk by hunk
```

Discarded unstaged edits were never stored anywhere, so `git restore` without `--staged` is one of the few operations that cannot be undone.

### 5.2 `git reset`: Moving a Branch and Choosing What Follows

`git reset <commit>` moves the current branch to `<commit>`. The mode decides whether the index and the working tree are reset to match.

```mermaid
flowchart LR
    S["--soft"] -->|"moves"| B1["branch pointer"]
    M["--mixed (default)"] -->|"moves"| B2["branch pointer"]
    M -->|"resets"| I2["index"]
    H["--hard"] -->|"moves"| B3["branch pointer"]
    H -->|"resets"| I3["index"]
    H -->|"overwrites"| W3["working tree"]
```

| Mode | Branch pointer | Index | Working tree | Typical use |
| --- | --- | --- | --- | --- |
| `--soft` | Moved | Kept | Kept | Re-commit the last commits as one, or fix the message |
| `--mixed` (default) | Moved | Reset | Kept | Undo commits but keep the changes unstaged |
| `--hard` | Moved | Reset | Reset | Throw away commits **and** uncommitted work |
| `--keep` | Moved | Reset | Kept where safe | Like `--hard` but aborts instead of destroying local edits |

```bash
git reset --soft HEAD~1          # undo the last commit, changes stay staged
git reset HEAD~1                 # undo the last commit, changes unstaged
git reset --hard HEAD~1          # undo the last commit and discard its changes
git reset --hard origin/main     # make the local branch match the remote exactly
git reset --keep HEAD~1          # safer --hard: refuses if it would lose edits
```

Committed work removed by `reset` is still recoverable from the reflog (section 5.5). Uncommitted work removed by `--hard` is not, except for staged content, whose blobs can sometimes be found with `git fsck --lost-found`.

### 5.3 Safe Public Undos with `git revert`

Once a commit has been pushed to a shared branch, do not reset it away: other clones still have it. `git revert` creates a **new** commit that applies the inverse patch, so history only moves forward.

```bash
git revert 8a3f2b1                 # new commit that undoes 8a3f2b1
git revert --no-edit HEAD~2..HEAD  # undo the last two commits, one revert each
git revert -n A B && git commit -m "revert: back out the cache rollout"   # one combined revert
git revert -m 1 4c9e1a2            # undo a merge, keeping its first parent's side
```

Reverting a merge with `-m 1` undoes the changes the merged branch brought in, but the branch's commits are still in history as merged. If you later fix the branch and merge it again, Git sees nothing new in the old commits and brings in only the new ones. The fix is to **revert the revert** first, then merge the follow-up work.

### 5.4 Cleaning Untracked Files

```bash
git clean -nd        # dry run: what would be removed (files and directories)
git clean -fd        # remove untracked files and directories
git clean -fdx       # also remove ignored files (build output, node_modules, .env!)
git clean -fdX       # remove only ignored files, keep untracked ones
git clean -i         # interactive selection
```

Untracked files are not in Git's object store, so `git clean` cannot be undone. Always run `-n` first, and be especially careful with `-x`, which deletes ignored local configuration such as `.env` files.

### 5.5 The Reflog: Git's Safety Net

The **reflog** is a local journal of every position each ref has had: commits, checkouts, resets, rebases, merges, amends. It lives in `.git/logs/` (or inside reftable) and is never pushed.

```bash
git reflog                     # HEAD's history
git reflog show feature        # one branch's history
git log -g --format='%h %gd %gs %cr'   # the same, with a custom format
```

```text
8a3f2b1 (HEAD -> main) HEAD@{0}: reset: moving to HEAD~1
e4f5a6b HEAD@{1}: commit: feat(user): implement avatar uploads
7c8d9e0 HEAD@{2}: checkout: moving from feature/avatar to main
a1b2c3d HEAD@{3}: commit: chore: update dependencies
```

Entries expire: by default after **90 days** for entries still reachable from the ref and **30 days** for unreachable ones (`gc.reflogExpire`, `gc.reflogExpireUnreachable`). Objects that nothing references, not even a reflog entry, are pruned by `git gc` once they are older than `gc.pruneExpire` (two weeks by default). Together these give you weeks, not hours, to notice a mistake.

**Rescuing an accidental hard reset:**

```bash
git reflog                       # find the line before "reset: moving to ..."
git reset --hard HEAD@{1}        # or the id from that line
```

**Recovering a deleted branch:**

```bash
git reflog | grep 'feature/payment'      # e.g. "checkout: moving from feature/payment to main"
git branch feature/payment e4f5a6b       # recreate it at its last tip
```

Deleting a branch also deletes that branch's own reflog, so look in `HEAD`'s reflog for the last time you had it checked out.

### 5.6 Investigating History with `git log`

```bash
git log --graph --oneline --decorate --all   # the whole graph
git log --author="Ada"                       # by author
git log --grep="OAuth2"                      # by message text
git log --follow -p -- src/server.sh         # one file across renames, with patches
git log -S "SECRET_TOKEN_V1" -p              # pickaxe: commits that add or remove that string
git log -G "timeout\s*=\s*[0-9]+"            # commits whose diff matches a regex
git log -L '/^handle_request/,+20:src/server.sh'   # history of one function's lines
git log --diff-filter=D --name-only          # commits that deleted files
```

`-S` finds commits where the **number of occurrences** of a string changes, which is ideal for "when was this function introduced or removed". `-G` matches any diff line against a regex, so it also finds commits that merely changed a line containing the pattern.

### 5.7 Code Archaeology with `git blame`

```bash
git blame -L 20,45 src/app.sh       # lines 20-45: commit, author, date per line
git blame -w src/app.sh             # ignore whitespace-only changes
git blame -C -C src/app.sh          # detect lines moved or copied from other files
git blame --ignore-rev 3f2a1bc src/app.sh      # skip a formatting commit
git config blame.ignoreRevsFile .git-blame-ignore-revs   # skip a committed list of them
```

Blame tells you which commit last touched a line, not who designed it. Follow up with `git show <commit>` and the pull request it came from; a `.git-blame-ignore-revs` file listing mass-reformatting commits keeps blame useful after a code style change.

### 5.8 Finding the Breaking Commit with `git bisect`

When you know a good commit and a bad one but not which change in between broke things, `git bisect` binary-searches the range: about `log2(N)` tests, so 7 for 100 commits and 10 for 1,000.

```mermaid
flowchart LR
    S["bisect start, mark bad and good"] --> M["Git checks out the midpoint"]
    M --> T{"test passes?"}
    T -->|"yes"| G["bisect good: search the newer half"]
    T -->|"no"| B["bisect bad: search the older half"]
    G --> M
    B --> M
    M -->|"one commit left"| F["first bad commit found"]
```

```bash
git bisect start
git bisect bad                    # the current commit is broken
git bisect good v2.1.0            # this tag was fine
# Git checks out a midpoint; test it, then:
git bisect good                   # or: git bisect bad, or git bisect skip if it cannot be tested
git bisect reset                  # back to where you started
```

Automate it with any command whose exit status reports the result: `0` means good, `125` means "cannot test, skip", any other value from 1 to 127 means bad.

```bash
git bisect start HEAD v2.1.0
git bisect run bash examples/run-all.sh
# 3f2a1bc... is the first bad commit
git bisect log > bisect.log       # save the session; replay with git bisect replay bisect.log
git bisect reset
```

Bisect needs every commit to build, which is another reason for the atomic commits of Stage 2. Use `--first-parent` (`git bisect start --first-parent`) to test only merge commits on main when individual branch commits do not build.

### 5.9 Pitfalls

| Pitfall | Symptom | Fix |
| --- | --- | --- |
| `git reset --hard` with uncommitted work | Edits are gone and not in the reflog | Commit or stash first; use `git reset --keep`, which refuses to destroy edits. |
| Resetting a pushed commit | `! [rejected] (non-fast-forward)`, or teammates' clones diverge after a force push | Use `git revert` on shared branches. |
| Re-merging a branch after reverting its merge | Only the newest commits arrive; the earlier fix "does not come back" | Revert the revert commit, then merge again. |
| `git clean -fdx` in the wrong directory | `.env`, local config and caches deleted | Always `git clean -nd` first; avoid `-x` unless you mean it. |
| Expecting the reflog on another machine | `fatal: ambiguous argument 'HEAD@{1}'` in a fresh clone | The reflog is local; recover on the machine where the mistake happened. |
| Bisecting over commits that do not build | Every step is "bad" for the wrong reason | Exit 125 from the test script for build failures so bisect skips them. |

### 5.10 Best Practices

- Prefer `revert` for anything pushed and `reset` only for local commits: revert keeps every clone consistent.
- Make a safety branch before risky operations (`git branch backup/before-rebase`): it is cheaper than reading the reflog later.
- Keep a `.git-blame-ignore-revs` file for formatting commits: blame stays meaningful after style changes.
- Write the bisect test script before you start: an automated `git bisect run` is faster and does not make judgement errors at step six.

[Back to top ⤴️](#-table-of-contents)

---

## 6. Stage 6: Scale, Automation & Power Tools

This stage covers the tools that make Git workable on large repositories and in teams: parking work with stash, working on several branches at once with worktrees, downloading less with shallow and partial clones, and automating checks with hooks. It assumes Stages 1-5.

```mermaid
flowchart TD
    BIG["Large or busy repository"] --> W["worktrees: several branches checked out at once"]
    BIG --> P["partial clone: --filter=blob:none"]
    BIG --> SP["sparse-checkout: only the directories you need"]
    BIG --> SH["shallow clone: --depth 1 for CI"]
    TEAM["Team rules"] --> HK["client hooks: fast feedback"]
    TEAM --> CI["CI and server hooks: enforcement"]
```

### 6.1 Stashing Work in Progress

`git stash` saves uncommitted changes and returns the working tree to `HEAD`, so you can switch branches or pull. Internally a stash is a commit whose parents are `HEAD` and a commit holding the index (plus a third parent for untracked files with `-u`), and `refs/stash` with its reflog forms the stack.

```bash
git stash push -m "WIP: customer table schema"   # save tracked changes with a label
git stash push -u -m "WIP incl. new files"       # include untracked files
git stash push -p                                # stash some hunks only
git stash push -- src/db/                        # stash only a path
git stash list                                   # stash@{0}: On main: WIP: customer table schema
git stash show -p stash@{0}                      # the stashed diff
git stash pop                                    # apply the newest stash and drop it if that succeeds
git stash apply stash@{1}                        # apply, keep it in the list
git stash drop stash@{0}
git stash branch feature/customer-table stash@{0}   # new branch at the stash's base, then apply
```

`git stash pop` that hits a conflict keeps the stash in the list, so nothing is lost; resolve, then `git stash drop`. `git stash branch` avoids conflicts altogether by starting from the commit the stash was made on.

### 6.2 Working on Several Branches with `git worktree`

A linked worktree is a second working directory attached to the same repository. Each worktree has its own `HEAD`, index and checked-out branch; all of them share one object store, refs and configuration. You can keep a long-running feature open in one folder and fix production in another, without stashing or re-installing dependencies.

```mermaid
flowchart LR
    REPO[".git: objects, refs, config"] --- MAIN["learn-git/ on feature/long-running-work"]
    REPO --- HOT["../hotfix-payment/ on hotfix/payment-timeout"]
    REPO --- REV["../review-142/ detached at a PR head"]
    HOT -.->|"own HEAD and index in .git/worktrees/hotfix-payment"| REPO
```

```bash
git worktree list
git worktree add -b hotfix/payment-timeout ../hotfix-payment origin/main
cd ../hotfix-payment
git commit -am "fix(payment): increase gateway read timeout to 15s"
git push -u origin hotfix/payment-timeout
cd -
git worktree remove ../hotfix-payment          # refuses if there are uncommitted changes
git worktree prune                             # clean metadata for folders deleted by hand
git worktree add --detach ../review-142 pr-142 # look at a PR without creating a branch
```

A branch can be checked out in only one worktree at a time; Git refuses a second checkout with `fatal: 'x' is already used by worktree at '...'`. That rule prevents two working trees from moving the same branch underneath each other.

### 6.3 Shallow Clones, Partial Clones and Sparse-Checkout

| Technique | Command | Downloads | Trade-off |
| --- | --- | --- | --- |
| Shallow clone | `git clone --depth 1 <url>` | Latest commit and its tree | No history: `log`, `blame` and `merge-base` are cut off; `git fetch --unshallow` to deepen |
| Blobless partial clone | `git clone --filter=blob:none <url>` | All commits and trees, blobs on demand | First checkout of old commits needs the network |
| Treeless partial clone | `git clone --filter=tree:0 <url>` | Commits only | `git log -- path` fetches trees lazily and is slow; best for throwaway CI |
| Sparse-checkout | `git sparse-checkout set packages/auth-service` | Combine with a partial clone | Only listed directories are written to disk |
| Backfill | `git backfill` | Missing blobs of a partial clone, in batches | Faster than fetching them one by one when you go offline |

```bash
git clone --filter=blob:none --sparse https://github.com/TheLearningHubOrg/learn-git.git
cd learn-git
git sparse-checkout set examples/03-branching    # cone mode: whole directories
git sparse-checkout list
git sparse-checkout disable                      # back to a full working tree
```

For CI, a shallow clone of the commit under test is usually enough, but any job that computes versions from tags, runs `git describe` or diffs against `main` needs `fetch-depth: 0` or a targeted `git fetch --depth=<n> origin main`.

### 6.4 Client-Side and Server-Side Hooks

Hooks are executables named after an event, run by Git with documented arguments. A non-zero exit from a "pre" hook aborts the operation.

| Hook | Runs | Arguments / input | Typical use |
| --- | --- | --- | --- |
| `pre-commit` | Before the message editor opens | none | Lint staged files, scan for secrets, check for conflict markers |
| `prepare-commit-msg` | Before the editor, after the default message is built | message file, source, commit id | Insert a ticket id from the branch name |
| `commit-msg` | After the message is written | message file | Validate Conventional Commits (section 2.5) |
| `post-commit` | After the commit is created | none | Notifications; cannot abort |
| `pre-rebase` | Before a rebase starts | upstream, branch | Refuse to rebase published branches |
| `pre-push` | Before objects are sent | remote name, URL; refs on stdin | Run the fast test suite, block pushes to `main` |
| `pre-receive` (server) | Before any ref is updated | old, new, ref per line on stdin | Enforce policy for every pusher |
| `update` (server) | Once per ref | ref, old, new | Per-branch rules |
| `post-receive` (server) | After refs are updated | same as pre-receive | Trigger deploys and notifications |

Client hooks run on developer machines and can be skipped with `--no-verify`. Server hooks (or the hosting platform's equivalent: branch protection, required status checks, push rulesets) are the only enforcement point.

### 6.5 Sharing Hooks: `core.hooksPath`, Husky and lint-staged

`.git/hooks` is not versioned, so hooks placed there exist on one machine only. Since 2.9 `core.hooksPath` points Git at a directory inside the repository instead, which works for any language:

```bash
mkdir -p .githooks
cp examples/02-everyday/bin/conventional-commit.sh .githooks/conventional-commit.sh
printf '#!/bin/sh\nexec bash .githooks/conventional-commit.sh "$1"\n' > .githooks/commit-msg
chmod +x .githooks/commit-msg
git add .githooks && git commit -m "build: share git hooks"
git config core.hooksPath .githooks      # each clone runs this once (or a setup script does)
```

JavaScript projects often use **Husky**, which sets `core.hooksPath` to `.husky/` from an npm `prepare` script, combined with **lint-staged**, which runs linters only on staged files:

```bash
npm install --save-dev husky lint-staged
npx husky init                       # creates .husky/pre-commit and the prepare script
echo "npx lint-staged" > .husky/pre-commit
```

```json
{
  "lint-staged": {
    "*.{ts,tsx,js}": ["eslint --fix", "prettier --write"]
  }
}
```

The other ecosystems have equivalents (the `pre-commit` framework for Python and polyglot repositories, Lefthook as a single binary). They all end up setting `core.hooksPath` or writing into `.git/hooks`.

### 6.6 Enforcing the Same Rules in CI

Because hooks can be skipped, run the checks again where they cannot be: in CI on every pull request. This GitHub Actions job validates every commit message in a pull request with the same script the local hook uses:

```yaml
name: Commit messages
on: pull_request
permissions:
  contents: read
jobs:
  conventional-commits:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v5
        with:
          fetch-depth: 0            # history is needed to list the PR's commits
      - name: Validate every commit in the pull request
        run: |
          base="${{ github.event.pull_request.base.sha }}"
          head="${{ github.event.pull_request.head.sha }}"
          status=0
          for sha in $(git rev-list --no-merges "$base..$head"); do
            git log -1 --format=%B "$sha" > /tmp/msg
            bash examples/02-everyday/bin/conventional-commit.sh /tmp/msg >/dev/null || { echo "bad: $sha"; status=1; }
          done
          exit "$status"
```

`fetch-depth: 0` matters: the default shallow checkout has only one commit, so `base..head` would be empty or fail with `fatal: Invalid revision range`.

### 6.7 Pitfalls

| Pitfall | Symptom | Fix |
| --- | --- | --- |
| Hook file not executable | The hook silently never runs (Git prints `hint: The '.git/hooks/pre-commit' hook was ignored because it's not set as executable`) | `chmod +x`; on Windows commit it with `git update-index --chmod=+x`. |
| Slow pre-commit hook | Developers start using `--no-verify` | Only check staged files; move full test runs to `pre-push` or CI. |
| `git stash pop` conflict | `CONFLICT (content)` and the stash is still listed | Resolve, `git add`, then `git stash drop` explicitly. |
| Same branch in two worktrees | `fatal: 'main' is already used by worktree at ...` | Use a new branch or `--detach` in the second worktree. |
| Shallow clone in a job that needs tags | `git describe` fails with `fatal: No names found, cannot describe anything` | `fetch-depth: 0` or `git fetch --tags --unshallow`. |

### 6.8 Best Practices

- Keep hooks fast and repeat them in CI: hooks give feedback in seconds, CI provides the guarantee.
- Version hooks in the repository with `core.hooksPath`: everyone runs the same checks, and the hooks get code review.
- Use worktrees instead of stash for anything longer than a few minutes: a worktree keeps state visible and survives a reboot.
- Use blobless clones for large repositories and sparse-checkout for monorepos: you keep full history without downloading every file version.

[Back to top ⤴️](#-table-of-contents)

---

## M1. Masterclass: Interactive History Surgery

Interactive rebase rewrites local history before you open a pull request: squash noise, reword messages, reorder, split and drop commits. This masterclass builds on section 3.7.

### M1.1 How the Sequencer Works

`git rebase -i` writes a todo list to `.git/rebase-merge/git-rebase-todo`, hands it to `GIT_SEQUENCE_EDITOR` (or your editor), then executes it one line at a time. `HEAD` is detached on the new base for the whole operation; the branch is moved only when the last line succeeds. If anything stops the run, the state lives in `.git/rebase-merge/` until you `--continue` or `--abort`.

```mermaid
sequenceDiagram
    participant You
    participant Seq as Sequencer
    participant Todo as git-rebase-todo
    participant Br as Branch ref
    You->>Seq: git rebase -i main
    Seq->>Todo: write pick lines for main..HEAD
    Seq->>You: open the editor on the todo list
    You-->>Todo: change verbs, reorder, save
    Seq->>Seq: detach HEAD at main
    loop each line
        Seq->>Seq: apply, squash, stop for edit or run exec
    end
    Seq->>Br: move the branch to the final commit
    Seq-->>You: Successfully rebased and updated refs/heads/feature
```

### M1.2 Worked Example: Cleaning a Branch Before Review

```bash
git rebase -i HEAD~4
```

The editor opens with:

```text
pick e4a1b2c feat(auth): add login endpoint
pick a1b2c3d fix(auth): fix typo in token expiration
pick f3e2d1c test(auth): add unit tests for JWT validator
pick 9d8c7b6 docs(auth): document authorization header format
```

Change it to:

```text
pick e4a1b2c feat(auth): add login endpoint
fixup a1b2c3d fix(auth): fix typo in token expiration
squash f3e2d1c test(auth): add unit tests for JWT validator
reword 9d8c7b6 docs(auth): document authorization header format
```

The typo fix disappears into the endpoint commit with no trace of its message, the tests join it with a combined message you edit, and the docs commit stops so you can rewrite its message. Two commits remain where there were four.

### M1.3 Splitting One Large Commit into Two

```bash
# 1. Mark the target commit "edit" in git rebase -i
# 2. When Git stops there, undo the commit but keep its changes in the working tree
git reset HEAD~1

# 3. Commit the first logical chunk
git add src/api/auth.sh
git commit -m "feat(auth): implement authentication core logic"

# 4. Commit the second logical chunk
git add tests/auth_test.sh
git commit -m "test(auth): cover the authentication endpoints"

# 5. Resume the rebase
git rebase --continue
```

### M1.4 Trade-offs Against the Alternatives

| Tool | Best for | Limits |
| --- | --- | --- |
| `git rebase -i` | Any combination of reorder, squash, split, drop | Manual; conflicts can repeat for each reordered commit |
| `git commit --fixup` + `--autosquash` | Review feedback on specific commits | Only folds into existing commits |
| `git commit --amend` | The last commit only | Cannot reach older commits |
| Squash merge on the host | One commit per pull request without local work | Loses the branch's internal history; `branch -d` no longer works |
| `git history` (experimental in 2.56) | Rewording, dropping or splitting one commit quickly | Options may change; not for scripts yet |

### M1.5 Production Checklist

- [ ] The branch is yours alone, or everyone who has it agreed to the rewrite.
- [ ] A backup ref exists (`git branch backup/<name>`), or you know the reflog entry to return to.
- [ ] Every commit in the result builds and passes tests (`git rebase -i --exec "<test command>"`).
- [ ] `git range-diff backup/<name>...HEAD` shows only the changes you intended.
- [ ] You push with `--force-with-lease`, never `--force`.

[Back to top ⤴️](#-table-of-contents)

---

## M2. Masterclass: Zero-Dependency Hooks as Quality Gates

Hooks written in plain shell need no runtime, no package manager and no network, so they work in every repository and every language. This masterclass builds a secret scanner and a message checker and places them correctly next to CI.

### M2.1 How Hooks Run

Git looks up the hook in `core.hooksPath` (default `.git/hooks`), runs it with the repository root as working directory and a documented set of arguments and environment variables (`GIT_DIR`, `GIT_INDEX_FILE` during commits), and treats a non-zero exit as "abort". Hooks never travel with a clone; sharing them is your job (section 6.5).

```mermaid
sequenceDiagram
    participant Dev
    participant Git
    participant PC as pre-commit
    participant CM as commit-msg
    Dev->>Git: git commit
    Git->>PC: run (index is final)
    PC-->>Git: exit 0 to continue, non-zero to abort
    Git->>Dev: open editor for the message
    Git->>CM: run with .git/COMMIT_EDITMSG
    CM-->>Git: exit 0 to continue, non-zero to abort
    Git->>Git: write the commit, move the branch
```

### M2.2 Worked Example: A Secret-Scanning `pre-commit` Hook

```bash
#!/bin/sh
# .githooks/pre-commit: block likely credentials in the staged diff.
red=$(printf '\033[31m'); reset=$(printf '\033[0m')

if git diff --cached -U0 | grep -E '^\+' | grep -Eq 'AKIA[0-9A-Z]{16}|ghp_[0-9A-Za-z]{36}|-----BEGIN (RSA|OPENSSH|EC) PRIVATE KEY-----'; then
  echo "${red}[pre-commit] staged changes contain what looks like a secret; commit aborted${reset}" >&2
  exit 1
fi

if git diff --cached --check >/dev/null 2>&1; then :; else
  echo "${red}[pre-commit] whitespace errors or conflict markers in staged files${reset}" >&2
  git diff --cached --check >&2
  exit 1
fi
exit 0
```

It scans only added lines (`^\+`) of the **staged** diff, so it checks exactly what will be committed and stays fast on large repositories. `git diff --cached --check` also catches leftover `<<<<<<<` markers. Pair it with the commit-msg validator from section 2.5.

### M2.3 Where Each Check Belongs

| Check | Client hook | CI on pull requests | Server / host rule |
| --- | --- | --- | --- |
| Commit message format | `commit-msg`, fast feedback | Re-check every commit | Optional push ruleset |
| Secrets | `pre-commit` | Full-history scanner | Host push protection, where available |
| Lint and format | `pre-commit` on staged files | Whole repository | n/a |
| Unit tests | `pre-push`, fast subset | Full suite | Required status check |
| No direct pushes to `main` | `pre-push` (advisory) | n/a | Branch protection (enforced) |

### M2.4 Production Checklist

- [ ] Hooks live in the repository and are installed with `core.hooksPath` by a documented setup step.
- [ ] Every hook finishes in a few seconds on a typical change.
- [ ] Every rule enforced by a hook is also enforced in CI or on the server.
- [ ] Hooks are shellchecked and tested like any other code.
- [ ] Error messages say what failed and how to fix it.

[Back to top ⤴️](#-table-of-contents)

---

## M3. Masterclass: Disaster Recovery Playbook

Git rarely deletes committed data immediately. Objects stay in the store until garbage collection prunes them, and reflog entries keep them reachable for weeks. This masterclass turns that into a playbook.

### M3.1 How Reachability and Garbage Collection Decide What Survives

```mermaid
flowchart TD
    O["object in .git/objects"] --> R{"reachable from a ref?"}
    R -->|"yes"| K["kept forever"]
    R -->|"no"| L{"reachable from a reflog entry?"}
    L -->|"yes"| E["kept until the entry expires: 90 days reachable, 30 days unreachable"]
    L -->|"no"| G{"older than gc.pruneExpire, 2 weeks?"}
    G -->|"no"| W["kept for now, findable with git fsck"]
    G -->|"yes"| P["pruned by the next git gc"]
```

### M3.2 Worked Scenarios

```bash
# Scenario 1: you ran "git branch -D feature-important"
git reflog
# 7c9a12b HEAD@{0}: checkout: moving from feature-important to main
# 3b4c5d6 HEAD@{1}: commit: complete stripe webhook integration
git branch feature-important 3b4c5d6

# Scenario 2: you ran "git reset --hard HEAD~10" and lost ten commits
git reflog show HEAD
git reset --hard HEAD@{1}

# Scenario 3: a stash was dropped with "git stash drop"
git fsck --unreachable --no-reflogs | awk '/commit/ {print $3}' |
  xargs git log --merges --no-walk --grep='WIP on' --format='%h %s'
git stash apply <id-from-the-list>

# Scenario 4: a rebase went wrong and you want the old branch back
git reset --hard ORIG_HEAD            # straight after the rebase
git reset --hard feature@{1}          # later: the branch's own reflog
```

Dropped stashes need `fsck` because a stash commit is a merge whose message starts with "WIP on" or "On" followed by the branch name, and once it is dropped from `refs/stash` nothing points at it.

### M3.3 Recovery Tools Compared

| Tool | Finds | Works after `git gc`? | Notes |
| --- | --- | --- | --- |
| `git reflog` | Every position of `HEAD` and branches | Yes, until entries expire | Local only; deleted branches lose their own reflog |
| `ORIG_HEAD` | The tip before the last reset, rebase or merge | Yes | Overwritten by the next such command |
| `git fsck --unreachable` / `--lost-found` | Dangling commits and blobs | Only until they are pruned | Also finds staged-but-never-committed blobs |
| Remote copies | Anything that was pushed | Yes | `git fetch` from the host or a teammate's clone |
| Backups and mirrors | Everything at backup time | Yes | The only defence against a force-pushed shared branch without reflogs |

### M3.4 Production Checklist

- [ ] Stop and do not run `git gc` or `git prune` until the lost work is recovered.
- [ ] Copy the `.git` directory before risky recovery attempts.
- [ ] Check `git reflog`, then `ORIG_HEAD`, then `git fsck`, in that order.
- [ ] Recreate a branch at the found id before doing anything else with it.
- [ ] Protect shared branches on the host so force pushes cannot destroy them in the first place.

[Back to top ⤴️](#-table-of-contents)

---

## 7. Stage 7: Staff Git Engineer Interview Handbook & Cheatsheet

The questions are grouped from fundamentals to scenarios. Answers link back to the sections that cover the topic in depth.

### 7.1 Core Concepts (Q1-Q10)

#### Q1. What is the difference between Git and GitHub?

Git is a distributed version control system: a program that runs locally and stores history in a `.git` directory. GitHub is one of several hosting services (with GitLab, Bitbucket, Gitea and others) that store Git repositories on a server and add collaboration features around them: pull requests, code review, issues, CI, access control and branch protection. You can use Git without any host, and every host speaks the same Git protocol.

#### Q2. What does `git init` do?

It creates a `.git` directory with an empty object store, `HEAD` pointing at an unborn branch (`refs/heads/main` with `-b main` or `init.defaultBranch`), a default config and sample hooks. It does not add or modify any of your files. Running it again in an existing repository is safe; it only re-creates missing pieces. `--bare` creates a repository without a working tree, which is what servers host.

#### Q3. What are the three states a tracked file can be in?

Modified (changed in the working tree but not staged), staged (its new content is in the index and will go into the next commit), and committed (the content is in a commit in the object store). Each corresponds to one of the three trees from section 1.8, and `git status --porcelain` shows the state as two columns: index vs `HEAD`, then working tree vs index.

#### Q4. What is the difference between `git add .`, `git add -A` and `git add -u`?

Since Git 2.0, `git add .` stages new, modified and deleted files under the current directory, and `git add -A` does the same for the whole repository wherever you run it. `git add -u` stages modifications and deletions of tracked files only and ignores new files. From the repository root `.` and `-A` behave the same; from a subdirectory `.` leaves changes elsewhere unstaged.

#### Q5. How do you view the commit history?

`git log` lists commits reachable from `HEAD`, newest first. `git log --oneline --graph --decorate --all` shows the whole graph compactly, `-p` adds patches, `-- <path>` limits it to a file, and `--first-parent` follows only the main line. `git show <commit>` displays one commit with its diff (section 2.7).

#### Q6. What is a detached HEAD?

`HEAD` normally contains the name of a branch. In detached state it contains a commit id directly, which happens when you check out a tag, a commit, or a remote-tracking branch, and during rebase and bisect. New commits in this state belong to no branch; once you switch away they are reachable only through the reflog. Save them with `git switch -c <name>` before leaving (section 1.6).

#### Q7. What is the difference between `git status` and `git diff`?

`git status` lists **which** paths differ between the three trees and whether they are untracked, staged or modified. `git diff` shows **what** changed inside the files: by default working tree vs index, with `--staged` index vs `HEAD`. Use status to decide what to do next and diff to review the content.

#### Q8. How do you discard unstaged changes to a file?

`git restore <file>` copies the index version back to the working tree (the older form is `git checkout -- <file>`). The discarded edits were never stored, so this cannot be undone. To discard staged changes too, use `git restore --staged --worktree <file>`.

#### Q9. What is `.gitignore` and how does it work?

A file of patterns for **untracked** paths that Git should not offer to add, such as build output, dependency directories and secrets. Rules can live in `.gitignore` files at any level, in `.git/info/exclude` and in a global excludes file, with later and deeper rules winning and `!pattern` re-including a path. Ignore rules have no effect on files that are already tracked; those need `git rm --cached` (section 2.6).

#### Q10. What is a remote?

A named URL of another repository, stored in `.git/config`, that you fetch from and push to. `origin` is the conventional name `git clone` gives the source. For each remote, Git keeps remote-tracking branches such as `origin/main` that record where the remote's branches were at the last fetch (section 4.2).

### 7.2 Internals & Performance (Q11-Q16)

#### Q11. What are Git's four object types and how do they relate?

A **blob** stores the bytes of one file with no name or metadata. A **tree** is a directory listing: entries of mode, type, object id and name, pointing at blobs and subtrees. A **commit** points at one root tree and zero or more parent commits and records author, committer and message. An **annotated tag** points at an object (usually a commit) and adds a tagger, message and optional signature.

Every object is stored as `<type> <size>\0<content>` and named by the hash of those bytes, so identical content is stored once and any change produces a new id. Because a commit's id covers its tree and its parents, one commit id identifies a complete snapshot and all history behind it (sections 1.4 and 1.5).

#### Q12. What is a directed acyclic graph and how does Git use it?

Commits are nodes, and each commit has edges to its parents, so history is a graph whose edges point backwards in time. It is acyclic because a commit's id depends on its parents' ids: a commit cannot be its own ancestor. Merges are nodes with two or more parents.

Every history operation is a graph operation. "Is this fix in the release?" is reachability (`git merge-base --is-ancestor`). `A..B` is set difference of reachable commits. A merge uses the merge base, the best common ancestor. Rebase and cherry-pick copy patches onto new parents, creating new nodes.

#### Q13. How does `git stash` work internally?

A stash entry is a commit `W` holding the working tree state, whose first parent is the `HEAD` commit at stash time and whose second parent is a commit `I` holding the index state. With `-u` a third parent holds untracked files. `refs/stash` points at the newest entry, and the older entries are that ref's reflog, which is why they are addressed as `stash@{n}`.

Because a stash is made of ordinary commits, `git stash apply` is a merge of those snapshots into the current tree, it can conflict like any merge, and a dropped stash can be recovered with `git fsck` until it is pruned (M3.2).

#### Q14. What is the reflog and how does it prevent data loss?

The reflog records every value each ref has had in this clone: commits, resets, rebases, checkouts, amends. If a reset, rebase or branch deletion makes commits unreachable from any branch, their ids are still in the reflog, and `git branch rescue HEAD@{n}` or `git reset --hard <id>` brings them back.

Entries expire after 90 days if still reachable and 30 days if unreachable, and only then can `git gc` prune the objects (after a further `gc.pruneExpire` grace period). The reflog is local and never pushed, so it cannot recover work lost on another machine (section 5.5).

#### Q15. How do linked worktrees work under the hood?

`git worktree add` creates a new directory with a `.git` **file** (not a directory) that points at `.git/worktrees/<name>/` in the main repository. That metadata directory holds the worktree's own `HEAD`, index and per-worktree refs and logs, while objects, branches, tags and config are shared. Git refuses to check out the same branch in two worktrees, because two indexes moving one branch would corrupt each other's view (section 6.2).

#### Q16. What is `git rerere` and when does it help?

"Reuse recorded resolution." With `rerere.enabled`, Git saves the conflicted hunks (the preimage) when a conflict appears and your resolved version (the postimage) when you commit, keyed by a hash of the conflict, in `.git/rr-cache`. When the same conflict appears again it applies the recorded resolution automatically.

It helps when the same conflict is resolved repeatedly: rebasing a long-lived branch several times, test-merging topic branches into an integration branch and discarding the result, or re-doing a merge after an abort. Review the replayed resolution before staging it; `git rerere forget <path>` deletes a wrong one (section 3.5).

### 7.3 Architecture & Design (Q17-Q22)

#### Q17. When would you merge and when would you rebase?

A merge combines two lines of history with a merge commit and rewrites nothing, so it is always safe on shared branches and preserves exactly what happened. A rebase replays your commits onto a new base, creating new commits, which gives a linear history that is easy to read and bisect.

Rebase branches that only you use, typically right before merging, and merge (or squash-merge) into shared branches. Teams that want linear history combine both: rebase the feature branch onto `main`, then fast-forward `main`. Never rebase a branch others have fetched without agreeing on it first (sections 3.3, 3.6 and 3.9).

#### Q18. What is the difference between `git fetch` and `git pull`?

`git fetch` downloads objects and updates remote-tracking branches such as `origin/main`; it never changes your local branches or files. `git pull` runs a fetch and then integrates the upstream into the current branch, by merge or by rebase depending on `pull.rebase`. Fetching first lets you inspect incoming work with `git log main..origin/main` before deciding how to integrate it (section 4.3).

#### Q19. Why is `git revert` preferred over `git reset` on shared branches?

`git revert` adds a new commit with the inverse patch, so history only moves forward and every clone can fast-forward to it. `git reset` moves the branch backwards; pushing that requires a force push, and everyone who had the removed commits now has a diverged branch that may reintroduce them on their next push.

Reverting a merge needs `-m 1` to say which parent is the mainline, and re-merging the same branch later requires reverting the revert first, because the original commits are still part of history (section 5.3).

#### Q20. What is the difference between `git push --force` and `--force-with-lease`?

`--force` replaces the remote branch with your local one unconditionally, discarding any commits others pushed since you last fetched. `--force-with-lease` sends the remote id you expect (your `origin/<branch>`) and the server rejects the push if the branch has moved since. Adding `--force-if-includes` also requires that the remote tip is in your local branch's history, which protects against background fetches silently updating the lease (section 4.4).

#### Q21. When is `git cherry-pick` the right tool, and what are its costs?

Cherry-pick applies the patch of one or more commits onto the current branch as new commits. It is the right tool for backporting a fix to a release branch, or taking one commit out of an abandoned branch. Use `-x` so the new commit records its origin.

The cost is duplication: the same change now exists as several commits with different ids, which must be kept in sync, and conflicts in later merges are possible if the branches diverge around them. When many changes need to flow between branches, merging or a fix-forward process from the oldest supported branch is easier to reason about (section 3.8).

#### Q22. Why were `git switch` and `git restore` introduced?

`git checkout` did two unrelated things: move `HEAD` to a branch or commit, and overwrite files from the index or a commit. The same command with an ambiguous argument could switch branches or silently discard edits. Git 2.23 split these into `git switch` (branches) and `git restore` (files), with clearer flags such as `--detach`, `--staged` and `--source`. `checkout` still works and is not deprecated (section 3.2).

### 7.4 Scenario & Debugging Questions (Q23-Q25)

#### Q23. You committed to the wrong branch locally. How do you fix it with `reset`, and which mode do you use?

Diagnose first: `git log --oneline -3` on the wrong branch and confirm nothing was pushed (`git status -sb` shows `ahead N`). Then create the right branch at the current commit (`git branch feature/x`), and move the wrong branch back with `git reset --hard HEAD~1` (or `--keep` to protect uncommitted edits). The commit now lives only on `feature/x`.

The modes differ in what follows the branch pointer: `--soft` keeps the changes staged (useful to re-commit them differently), `--mixed` keeps them unstaged, and `--hard` discards them from the index and working tree. Prevent a repeat with a prompt or status line that shows the current branch.

#### Q24. A merge stopped with conflicts. How do you resolve it safely?

List the conflicted paths (`git diff --name-only --diff-filter=U`), and for each one read the markers with `zdiff3` so you see the base as well as both sides. Decide what the combined result should be, edit the file, remove all markers, and run the tests. `git show :1:<path>`, `:2:` and `:3:` show base, ours and theirs if you need them separately; `git checkout --ours/--theirs` takes one side wholesale.

Stage each resolved file with `git add`, check `git diff --cached --check` for leftover markers, and conclude with `git merge --continue` (or `git commit`). If the resolution goes badly, `git merge --abort` restores the pre-merge state. Enable `rerere` so the same conflict never has to be resolved twice (sections 3.4 and 3.5).

#### Q25. The working tree is full of build artefacts and stray files. How do you clean it safely?

Run `git clean -nd` to see what would be removed: untracked files and directories, but not ignored ones. If the list is right, run `git clean -fd`. Add `-x` only if you also want ignored files such as build output and dependency folders removed, and remember that this also deletes ignored local files like `.env`. Untracked files are not in the object store, so a clean cannot be undone (section 5.4).

### 7.5 Staff Cheatsheet

| Need | Git answer | Gotcha |
| --- | --- | --- |
| Discard unstaged edits to a file | `git restore <file>` | Cannot be undone |
| Unstage a file, keep the edit | `git restore --staged <file>` | |
| Undo the last commit, keep changes staged | `git reset --soft HEAD~1` | Only for unpushed commits |
| Undo the last commit, keep changes unstaged | `git reset HEAD~1` | |
| Undo a pushed commit | `git revert <id>` | Merges need `-m 1` |
| Recover after `reset --hard` | `git reflog`, then `git reset --hard HEAD@{n}` | Uncommitted edits are not in the reflog |
| Recover a deleted branch | `git reflog`, then `git branch <name> <id>` | The branch's own reflog is gone; use `HEAD`'s |
| Abort a merge or rebase | `git merge --abort` / `git rebase --abort` | |
| Integrate main into my private branch | `git rebase main` | New ids; force-push with `--force-with-lease` |
| Push a rewritten branch | `git push --force-with-lease` | Add `--force-if-includes` |
| Find the commit that broke a test | `git bisect run <cmd>` | Exit 125 to skip untestable commits |
| Find when a string appeared | `git log -S '<string>'` | `-G` for a regex on diff lines |
| What does this branch add? | `git log main..HEAD`, `git diff main...HEAD` | Two dots for log, three for diff |
| Backport one fix | `git cherry-pick -x <id>` | Creates a copy with a new id |
| Work on two branches at once | `git worktree add ../dir <branch>` | One branch per worktree |
| Clone a huge repository | `git clone --filter=blob:none --sparse <url>` | Old blobs download on demand |

[Back to top ⤴️](#-table-of-contents)

---

## 🧪 Example Projects

| Project | Builds on | What you practise | Stretch goal |
| --- | --- | --- | --- |
| [Self-checking examples](./examples/) (in this repo) | [Stages 1-3](#1-stage-1-gits-data-model-installation--configuration) | Object model, staging, hooks, merges, conflicts, rebase, cherry-pick, each asserted against real Git output | Add an example for a Stage 4-6 command with the same `assert.sh` helpers |
| Plumbing-only commit builder | [1.4](#14-the-object-database-blobs-trees-commits-and-tags), [1.6](#16-refs-head-and-detached-head) | `hash-object`, `mktree`, `commit-tree`, `update-ref` | Recreate an existing commit byte for byte and get the same id |
| Team hooks package | [2.5](#25-committing-well-atomic-commits-and-conventional-commits), [6.5](#65-sharing-hooks-corehookspath-husky-and-lint-staged) | `commit-msg` and `pre-commit` hooks shared with `core.hooksPath` | Run the same scripts as a CI job (section 6.6) |
| Changelog generator | [2.5](#25-committing-well-atomic-commits-and-conventional-commits), [2.7](#27-looking-back-log-show-and-revision-syntax) | Parse `git log --format` output between two tags into a Markdown changelog | Bump the version (major/minor/patch) from the commit types |
| Conflict lab | [3.4](#34-resolving-conflicts), [3.5](#35-reusing-resolutions-with-rerere) | Create every conflict type (content, modify/delete, rename/rename) and resolve it | Write a merge driver in `.gitattributes` for a JSON file |
| Stacked-branch workflow | [3.7](#37-interactive-rebase-autosquash-and-stacked-branches) | Three dependent branches kept in sync with `--update-refs` | Script "restack after main moves" as a Git alias |
| Bisect a planted regression | [5.8](#58-finding-the-breaking-commit-with-git-bisect) | Generate 200 commits with one bad change, find it with `git bisect run` | Add untestable commits and handle them with exit code 125 |
| Repository health report | [1.7](#17-anatomy-of-the-git-directory), [6.3](#63-shallow-clones-partial-clones-and-sparse-checkout) | `count-objects`, `verify-pack`, largest blobs, ref counts | Compare blobless, treeless and full clones of the same repository |

## 📝 Cheat Sheets

### CLI / Commands

```bash
# Setup
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --list --show-origin

# Start
git init -b main
git clone <url>

# Inspect
git status -sb
git diff                      # working tree vs index
git diff --staged             # index vs HEAD
git log --oneline --graph --decorate --all
git show <commit>
git blame -L 10,30 <file>

# Record
git add -p
git restore --staged <file>
git commit -m "feat(scope): description"
git commit --amend --no-edit
git commit --fixup=<commit>

# Branch and integrate
git switch -c <branch>
git merge --ff-only <branch>
git merge --no-ff <branch>
git rebase main
git rebase -i --autosquash main
git cherry-pick -x <commit>

# Share
git fetch --prune
git pull --rebase
git push -u origin <branch>
git push --force-with-lease

# Undo and recover
git restore <file>
git reset --soft HEAD~1
git revert <commit>
git reflog
git clean -nd

# Investigate
git log -S "<string>"
git bisect start HEAD <good>
git bisect run <cmd>

# Scale
git stash push -m "msg"
git worktree add ../dir <branch>
git clone --filter=blob:none --sparse <url>
git sparse-checkout set <dir>
```

### Revision and Range Quick Reference

| Task | Code |
| --- | --- |
| First parent of `HEAD` | `HEAD^` or `HEAD~1` |
| Second parent of a merge | `HEAD^2` |
| Three commits back along first parents | `HEAD~3` |
| Commits on `feature` not on `main` | `main..feature` |
| Commits on either side, not both | `main...feature` |
| Diff a branch against its merge base | `git diff main...feature` |
| Where `main` was before the last move | `main@{1}` |
| The upstream of the current branch | `@{u}` |
| A file at a commit | `git show <commit>:<path>` |
| The staged version of a file | `git show :<path>` |
| The commit a tag points to | `v1.0.0^{commit}` |
| Newest commit whose message matches | `:/<text>` |

## 📚 Resources

- [Git documentation](https://git-scm.com/docs)
- [Pro Git book](https://git-scm.com/book/en/v2), the official book, free online
- [Git release notes](https://github.com/git/git/tree/master/Documentation/RelNotes)
- [Git source repository](https://github.com/git/git)
- [Git for Windows release notes](https://github.com/git-for-windows/git/releases)
- [Conventional Commits specification](https://www.conventionalcommits.org/en/v1.0.0/)
- [GitHub Docs: about pull requests](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/about-pull-requests)

## 🤝 Contributing

Contributions are welcome. Read the [contributing guide](https://github.com/TheLearningHubOrg/.github/blob/main/CONTRIBUTING.md) and the [code of conduct](https://github.com/TheLearningHubOrg/.github/blob/main/CODE_OF_CONDUCT.md) before you open a pull request. Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/), which drive the automated changelog.

## 📄 License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [Git](https://git-scm.com/) and its maintainers
- [GNU Bash](https://www.gnu.org/software/bash/), which runs every example
- [ShellCheck](https://www.shellcheck.net/), which lints them in CI
- [Alpine Linux](https://alpinelinux.org/), the base of the examples image
- [Mermaid](https://mermaid.js.org/), for the diagrams

## 🌐 Connect with me

- [Twitter](https://twitter.com/manthan_ank)
- [LinkedIn](https://www.linkedin.com/in/manthanank)
- [Facebook](https://www.facebook.com/manthanank/)
- [Instagram](https://www.instagram.com/manthan_ank/)
- [YouTube](https://www.youtube.com/@manthanank)
- [GitHub](https://github.com/manthanank)

## ☕ Support

If you like this learning repository and find it useful, consider buying me a coffee or sponsoring me through GitHub Sponsors. Your support helps me keep these guides up to date. Thank you!

[![Buy Me A Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-donate-FFDD00?logo=buymeacoffee&logoColor=000)](https://www.buymeacoffee.com/manthanank)

[![Sponsor Me](https://img.shields.io/badge/Sponsor-GitHub-green?logo=github)](https://github.com/sponsors/manthanank)

---

Show your support by 🌟 the repository.
