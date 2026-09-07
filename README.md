# Learn Git 🚀

<div align="center">

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Docker Image CI](https://github.com/manthanank/learn-git/actions/workflows/docker.yml/badge.svg)](https://github.com/manthanank/learn-git/actions/workflows/docker.yml)
[![Releases](https://github.com/manthanank/learn-git/actions/workflows/releases.yml/badge.svg)](https://github.com/manthanank/learn-git/actions/workflows/releases.yml)
[![Git Version](https://img.shields.io/badge/Git-2.40+-orange.svg?logo=git)](https://git-scm.com/)
[![Tested with Vitest](https://img.shields.io/badge/Tested%20with-Vitest-yellow.svg?logo=vitest)](https://vitest.dev/)

An exhaustive, battle-tested, enterprise-grade curriculum and reference manual for mastering **Git**, distributed version control internals, branching workflows, disaster recovery (`reflog`), automation hooks, and industrial collaboration patterns.

[Getting Started](#-getting-started--configuration) • [Git Internals](#-git-core-internals--architecture) • [Branching & Merging](#-branching-merging--rebasing-mastery) • [Disaster Recovery](#-undoing-changes--disaster-recovery) • [Interview Prep](#-git-interview-questions--answers) • [Cheat Sheet](#-comprehensive-git-cheat-sheet)

<br/>

<a href="https://www.buymeacoffee.com/manthanank">
  <img src="public/bmc-button.svg" alt="Buy Me A Coffee" width="180">
</a>

</div>

---

## 📋 Table of Contents

1. [Introduction & Philosophy](#-introduction--philosophy)
   - [What is Version Control?](#what-is-version-control)
   - [Centralized (CVCS) vs Distributed (DVCS)](#centralized-vs-distributed)
   - [The Genesis & Design Goals of Git](#the-genesis-of-git)
2. [Git Core Internals & Architecture](#-git-core-internals--architecture)
   - [The Directed Acyclic Graph (DAG)](#the-directed-acyclic-graph)
   - [The 4 Git Objects: Blobs, Trees, Commits, Annotated Tags](#the-4-git-objects)
   - [Content-Addressable Storage (SHA-1 & SHA-256)](#content-addressable-storage)
   - [Anatomy of the `.git` Directory](#anatomy-of-the-git-directory)
   - [The Three Trees / States: Working Directory, Index (Staging), HEAD](#the-three-trees)
3. [Getting Started & Configuration](#-getting-started--configuration)
   - [Installation across Platforms](#installation)
   - [Configuration Scopes (System, Global, Local, Worktree)](#configuration-scopes)
   - [Essential Settings (name, email, core.editor, autocrlf)](#essential-settings)
   - [SSH Key Authentication & GPG Commit Signing](#ssh-and-gpg-signing)
   - [Productivity Aliases](#productivity-aliases)
4. [The Everyday Lifecycle](#-the-everyday-lifecycle)
   - [Repository Initialization (`init`, `clone`)](#repository-initialization)
   - [Tracking & Staging (`status`, `add`, interactive `add -p`)](#tracking-and-staging)
   - [Diffing States (`diff`, `diff --staged`, word diffs)](#diffing-states)
   - [Committing Effectively & Conventional Commits Standard](#committing-effectively)
5. [Branching, Merging & Rebasing Mastery](#-branching-merging--rebasing-mastery)
   - [Branch Mechanics: Pointers to Commits](#branch-mechanics)
   - [Fast-Forward vs 3-Way Merges](#fast-forward-vs-3-way-merges)
   - [Squash Merging](#squash-merging)
   - [Rebasing: Linear History vs True History](#rebasing)
   - [Interactive Rebasing (`rebase -i`: squash, reword, drop, edit)](#interactive-rebasing)
   - [Cherry-Picking Commits](#cherry-picking)
   - [Conflict Resolution & `git rerere` (Reuse Recorded Resolution)](#conflict-resolution)
6. [Undoing Changes & Disaster Recovery](#-undoing-changes--disaster-recovery)
   - [Discarding Changes with `git restore`](#discarding-changes-with-git-restore)
   - [The `git reset` Tri-State (--soft, --mixed, --hard)](#the-git-reset-tri-state)
   - [Safe Public Undos with `git revert`](#safe-public-undos-with-git-revert)
   - [Cleaning Untracked Files (`git clean -fd`)](#cleaning-untracked-files)
   - [The Safety Net: `git reflog` & Rescuing "Lost" Commits](#the-safety-net-git-reflog)
7. [Remotes & Distributed Collaboration](#-remotes--distributed-collaboration)
   - [Managing Remotes (`remote add`, `rename`, `set-url`)](#managing-remotes)
   - [Fetching vs Pulling (`pull --rebase` vs `pull --no-rebase`)](#fetching-vs-pulling)
   - [Pushing Safely: Why `--force-with-lease` Beats `--force`](#pushing-safely)
   - [Tracking Branches & Upstream Configuration](#tracking-branches)
8. [Advanced Inspection & History Navigation](#-advanced-inspection--history-navigation)
   - [Mastering `git log` (formatting, graph, pickaxe `-S`, author)](#mastering-git-log)
   - [Code Archaeology with `git blame`](#code-archaeology-with-git-blame)
   - [Automated Bug Hunting with `git bisect`](#automated-bug-hunting-with-git-bisect)
9. [Productivity Power Tools](#-productivity-power-tools)
   - [Stashing Changes (`stash push`, `pop`, `apply`, `branch`)](#stashing-changes)
   - [Concurrent Development with `git worktree`](#concurrent-development-with-git-worktree)
   - [Monorepo Optimization: Sparse-Checkout & Shallow Clones](#monorepo-optimization)
10. [Git Hooks & CI Automation](#-git-hooks--ci-automation)
    - [Client-Side Hooks (pre-commit, commit-msg, pre-push)](#client-side-hooks)
    - [Husky & lint-staged Integration](#husky-and-lint-staged)
    - [GitHub Actions Integration](#github-actions-integration)
11. [Industry Workflows & Branching Strategies](#-industry-workflows--branching-strategies)
    - [Git Flow vs GitHub Flow vs Trunk-Based Development](#branching-strategies)
    - [Pull Requests & Code Review Etiquette](#pull-requests)
12. [Git Interview Questions & Answers](#-git-interview-questions--answers)
    - [Beginner Questions (1-10)](#beginner-questions)
    - [Intermediate Questions (11-25)](#intermediate-questions)
    - [Senior & Architectural Questions (26-40)](#senior--architectural-questions)
13. [Comprehensive Git Cheat Sheet](#-comprehensive-git-cheat-sheet)
    - [Everyday Commands Reference](#everyday-commands-reference)
    - [Emergency Rescue Commands](#emergency-rescue-commands)
14. [Community & Contributing](#-community--contributing)
15. [Author & Sponsorship](#-author--sponsorship)

---

## 🌟 Introduction & Philosophy

### What is Version Control?

A **Version Control System (VCS)** is a software engineering tool that tracks changes to source code and assets over time. It allows developers to review historical states, revert erroneous modifications, isolate experimental features into branches, and merge concurrent contributions from distributed engineering teams.

### Centralized vs Distributed

```
CENTRALIZED VCS (Subversion, TFVC, Perforce)
       ┌──────────────────────┐
       │   Central Server     │  <-- Single point of failure;
       │  (Full History DB)   │      Offline work is impossible.
       └──────────┬───────────┘
          ▲       │       ▲
          │       │       │
       ┌──┴──┐ ┌──┴──┐ ┌──┴──┐
       │Dev 1│ │Dev 2│ │Dev 3│  <-- Only hold shallow working snapshots.
       └─────┘ └─────┘ └─────┘

DISTRIBUTED VCS (Git, Mercurial)
       ┌──────────────────────┐
       │ Remote Host (GitHub) │  <-- Merely a designated sync node.
       │  (Full Repository)   │
       └──────────┬───────────┘
          ▲       │       ▲
          │ push  │ clone │ fetch
          ▼       ▼       ▼
       ┌──────────────────────┐
       │ Developer Workstation│  <-- Every workstation has the FULL repository,
       │  (Full Repository)   │      commit history, and branch tree locally!
       └──────────────────────┘
```

### The Genesis of Git

In 2005, Linus Torvalds created Git in just under two weeks to manage the development of the Linux kernel after the proprietary BitKeeper license was revoked. The design was guided by non-negotiable principles:
1. **Speed & Scalability**: Operations must execute in milliseconds using local disk caching.
2. **Cryptographic Integrity**: Content is immutable and tamper-proof via cryptographic hashes.
3. **Non-Linear Development**: Branching and merging must be frictionless and instant.
4. **Resilience**: Complete decentralization ensures no central point of failure.

---

## 🔬 Git Core Internals & Architecture

Most developers think of Git as a series of file diffs (deltas). **Git does not store diffs.** Git is a content-addressable filesystem that stores a stream of complete snapshots.

```
File Delta Model (Other VCS)
Version 1 ──> Diff A ──> Diff B ──> Diff C

Git Snapshot Model (Git)
Version 1 ──> Version 2 ──> Version 3 (Snapshot of entire repo state)
```

### The 4 Git Objects

Everything in a Git repository is stored in the object database (`.git/objects/`) as one of four object types, compressed with zlib and addressed by its SHA hash:

1. **Blob (Binary Large Object)**: Stores raw file contents (code, text, images). A blob has no filename, no timestamp, and no permissions—only content bytes.
2. **Tree**: Represents a directory structure. A tree maps directory entries to blob hashes (files with filenames and chmod modes) and other sub-tree hashes (subdirectories).
3. **Commit**: A permanent snapshot record containing:
   - A pointer to the root **Tree** hash.
   - Zero or more **Parent** commit hashes (0 for initial commit, 1 for normal commit, 2+ for merge commits).
   - Author metadata (Name, Email, Timestamp).
   - Committer metadata (Name, Email, Timestamp).
   - The commit message.
4. **Annotated Tag**: A permanent pointer to a specific commit containing tagger metadata, date, and a signature.

```
┌─────────────────────────────────────────────────────────────┐
│                        COMMIT OBJECT                        │
│ Hash: 8a3f2b...                                             │
│ Tree: 4c9e1a...                                             │
│ Parent: 1b2d3e...                                           │
│ Author: Manthan Ankolekar <manthan.ank46@gmail.com>         │
│ Message: feat: add authentication middleware                │
└──────────────────────────────┬──────────────────────────────┘
                               │ points to root tree
                               ▼
               ┌──────────────────────────────┐
               │         TREE OBJECT          │
               │ Mode   Type  Hash    Name    │
               │ 100644 blob  a1b2... app.ts  │
               │ 040000 tree  f3c8... src/    │
               └───────────────┬──────────────┘
                               │
               ┌───────────────┴──────────────┐
               ▼                              ▼
      ┌─────────────────┐            ┌─────────────────┐
      │   BLOB OBJECT   │            │   BLOB OBJECT   │
      │   (file data)   │            │   (file data)   │
      └─────────────────┘            └─────────────────┘
```

### Anatomy of the `.git` Directory

When you initialize a repository with `git init`, Git creates a hidden `.git` folder containing:

| File / Folder | Purpose |
| :--- | :--- |
| `HEAD` | Reference pointer to the currently checked-out branch (`ref: refs/heads/main`) or commit. |
| `index` | Binary file containing the Staging Area—the proposed next commit snapshot. |
| `objects/` | The content-addressable object store holding all blobs, trees, and commits. |
| `refs/heads/` | Local branch pointers (each file contains a 40-character commit hash). |
| `refs/remotes/` | Remote-tracking branch pointers (e.g., `origin/main`). |
| `refs/tags/` | Tag pointers marking releases. |
| `hooks/` | Client-side execution scripts triggered on Git events (`pre-commit`, `commit-msg`). |
| `config` | Repository-specific configuration options. |
| `logs/HEAD` | Reflog history tracking every change of the HEAD pointer. |

### The Three Trees

A Git workspace operates across three conceptual tiers:

```
┌────────────────────────┐      git add       ┌────────────────────────┐     git commit     ┌────────────────────────┐
│   Working Directory    │ ─────────────────> │      Staging Area      │ ─────────────────> │    Repository (HEAD)   │
│ (Active file on disk)  │ <───────────────── │    (The Index file)    │ <───────────────── │  (Committed snapshots) │
└────────────────────────┘    git checkout    └────────────────────────┘      git reset     └────────────────────────┘
```

1. **Working Directory**: The sandbox where you edit files with your editor.
2. **Staging Area (Index)**: The preparation staging area where changes are organized before committing.
3. **Repository (HEAD)**: The immutable history of recorded commits.


## ⚙️ Getting Started & Configuration

### Configuration Scopes

Git evaluates configurations in four hierarchical levels. More specific scopes override broader ones:

```
[ System ]  /etc/gitconfig (All users on OS machine)
    │
    ▼
[ Global ]  ~/.gitconfig or ~/.config/git/config (User-wide)
    │
    ▼
[ Local ]   .git/config (Specific to this repository)
    │
    ▼
[ Worktree] .git/config.worktree (Specific to this worktree)
```

Commands to view and manage configurations:

```bash
# View all active configurations with origin files
git config --list --show-origin

# Set configuration globally
git config --global user.name "Manthan Ankolekar"
git config --global user.email "manthan.ank46@gmail.com"
```

### Essential Production Settings

```bash
# 1. Set standard initial branch name to main
git config --global init.defaultBranch main

# 2. Line ending handling (Windows: crlf conversion; macOS/Linux: input conversion)
# Windows:
git config --global core.autocrlf true
# macOS / Linux:
git config --global core.autocrlf input

# 3. Default text editor (e.g. VS Code, Vim, Nano)
git config --global core.editor "code --wait"

# 4. Pull behavior: Rebase feature branches by default to avoid merge bubbles
git config --global pull.rebase true

# 5. Push behavior: Push only current branch to upstream
git config --global push.default simple

# 6. Enable recorded conflict resolutions (rerere)
git config --global rerere.enabled true
```

### SSH Key Authentication & GPG Commit Signing

Using SSH keys eliminates the need to enter personal access tokens for every Git interaction:

```bash
# Generate Ed25519 SSH Key (Industry Standard)
ssh-keygen -t ed25519 -C "manthan.ank46@gmail.com"

# Start SSH Agent and add key
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519

# Copy public key to clipboard and add to GitHub Settings -> SSH and GPG Keys
cat ~/.ssh/id_ed25519.pub
```

Configuring GPG commit signing for verified badges on GitHub:

```bash
# Generate GPG key
gpg --full-generate-key

# Get long key ID
gpg --list-secret-keys --keyid-format=long

# Configure Git to sign all commits automatically
git config --global user.signingkey <YOUR_GPG_KEY_ID>
git config --global commit.gpgsign true
```

### Productivity Aliases

Boost your daily velocity with powerful Git aliases:

```bash
git config --global alias.st "status -s"
git config --global alias.co "checkout"
git config --global alias.br "branch"
git config --global alias.ci "commit"
git config --global alias.unstage "restore --staged"
git config --global alias.lg "log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit"
```

---

## 🔄 The Everyday Lifecycle

### Repository Initialization & Cloning

```bash
# Initialize a new local repository
git init my-project
cd my-project

# Clone a remote repository over SSH
git clone git@github.com:manthanank/learn-git.git

# Clone with submodules
git clone --recurse-submodules git@github.com:manthanank/learn-git.git
```

### Tracking & Staging

```bash
# Check status in short format (XY status codes)
git status -s

# Stage individual files
git add src/app.ts

# Stage all modified and deleted files in workspace
git add -A

# Interactive staging: Stage specific hunks of a file selectively
git add -p src/server.ts
```

Interactive Staging Options in `git add -p`:
- `y`: Stage this hunk.
- `n`: Do not stage this hunk.
- `q`: Quit; do not stage this hunk or any remaining hunks.
- `a`: Stage this hunk and all later hunks in the file.
- `d`: Do not stage this hunk or any later hunks in the file.
- `s`: Split the current hunk into smaller hunks.
- `e`: Manually edit the current hunk.

### Diffing States

```bash
# Diff unstaged modifications in Working Tree against Staging Area (Index)
git diff

# Diff staged modifications against HEAD (what will be committed)
git diff --staged

# View diff statistics (files changed, insertions, deletions)
git diff --stat

# Word-level diff highlighting inline text changes rather than full lines
git diff --word-diff
```

### Committing Effectively & Conventional Commits Standard

A great commit is **atomic** (encapsulates a single cohesive change), builds cleanly, and includes an explanatory message following the **Conventional Commits** specification:

```
<type>(<optional scope>): <description>

[optional body]

[optional footer(s)]
```

Standard Commit Types:
- `feat`: A new feature introduced for the user
- `fix`: A bug fix
- `docs`: Documentation alterations only
- `style`: Formatting changes that do not affect the meaning of the code
- `refactor`: Code change that neither fixes a bug nor adds a feature
- `perf`: Code change that improves performance
- `test`: Adding missing tests or correcting existing tests
- `build`: Changes affecting the build system or external dependencies
- `ci`: Changes to CI/CD configuration files and scripts
- `chore`: Routine maintenance tasks

Example Conventional Commit:
```bash
git commit -m "feat(auth): implement JWT token rotation with Redis blacklist

- Generate short-lived 15m access tokens and 7d refresh tokens
- Store revoked tokens in Redis cluster with automatic TTL expiry
- Resolves: #142"
```


## 🌿 Branching, Merging & Rebasing Mastery

### Branch Mechanics

In Git, a branch is not an expensive copy of files. A branch is simply a **41-byte text file containing a 40-character SHA hash pointer** to a commit. Creating or deleting a branch takes less than 1 millisecond.

```bash
# Create a new branch
git branch feature/payment

# Switch to the branch (modern syntax)
git switch feature/payment

# Create and switch in a single command
git switch -c feature/payment
# or classic:
git checkout -b feature/payment

# List all local branches with their latest commits
git branch -v

# Rename a branch
git branch -m old-name new-name

# Safely delete a branch (only if merged)
git branch -d feature/payment

# Force delete an unmerged branch
git branch -D feature/payment
```

### Fast-Forward vs 3-Way Merges

```
FAST-FORWARD MERGE:
Before:
main:     A ─── B
                 feature:          C ─── D

Command: (on main) git merge feature
After:
main:     A ─── B ─── C ─── D (main pointer simply moves forward!)
```

```
3-WAY MERGE:
Before:
main:     A ─── B ─── E (main has new commits)
                 feature:          C ─── D

Command: (on main) git merge feature
After:
main:     A ─── B ─── E ─────── M (New Merge Commit M with parents E and D)
                 \             /
feature:          C ─── D ────┘
```

```bash
# Standard merge (fast-forwards if possible, creates merge commit otherwise)
git merge feature/payment

# Prevent fast-forwarding to preserve explicit merge bubble for history auditing
git merge --no-ff feature/payment

# Squash merge: Flattens all commits from feature branch into one single staged commit on main
git merge --squash feature/payment
git commit -m "feat(payment): integrate Stripe checkout flow"
```

### Rebasing: Linear History vs True History

Rebasing rewrites the commit history by taking commits from your feature branch and replaying them on top of another branch tip:

```
REBASE:
Before:
main:     A ─── B ─── E
                 feature:          C ─── D

Command: (on feature) git rebase main
After:
main:     A ─── B ─── E
                       feature:                C' ─── D' (Commits C and D are re-created with new hashes!)
```

> [!WARNING]
> **The Golden Rule of Rebasing**: Never rebase commits that have been pushed to a shared public branch (like `main` or `develop`). Rebasing rewrites commit hashes, breaking the history for all other team members collaborating on that branch. Rebase only your local private feature branches!

### Interactive Rebasing (`git rebase -i`)

Clean up messy local commits into clean, logical atomic units before opening a Pull Request:

```bash
# Interactively rebase the last 4 commits
git rebase -i HEAD~4
```

An editor opens with a list of commits and available commands:

```
pick a1b2c3d feat(user): add user model
pick e4f5g6h fix typo in user model
pick 7i8j9k0 feat(user): add user controller
pick 1l2m3n4 fix tests

# Commands:
# p, pick <commit> = use commit
# r, reword <commit> = use commit, but edit the commit message
# e, edit <commit> = use commit, but stop for amending
# s, squash <commit> = meld into previous commit and keep message
# f, fixup <commit> = like "squash", but discard this commit's log message
# d, drop <commit> = remove commit
```

By changing `pick e4f5g6h` to `f e4f5g6h`, the typo fix is seamlessly absorbed into `feat(user): add user model` without leaving messy commit noise in the permanent git history!

### Cherry-Picking Commits

Apply an individual commit from another branch onto your current branch:

```bash
# Apply a specific commit
git cherry-pick 8a3f2b1

# Cherry-pick without committing immediately (stages changes)
git cherry-pick -n 8a3f2b1
```

### Conflict Resolution & `git rerere`

When two branches modify the same lines of code, Git pauses and marks the conflict markers in the affected files:

```
<<<<<<< HEAD (Current Branch)
const PORT = process.env.PORT || 3000;
=======
const PORT = process.env.PORT || 8080;
>>>>>>> feature/port-update (Incoming Branch)
```

1. Edit the file to choose or combine the desired code.
2. Remove the conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`).
3. Stage the resolved files: `git add <file>`.
4. Conclude the operation: `git merge --continue` or `git rebase --continue`.
5. To abort and return to pre-merge state: `git merge --abort` or `git rebase --abort`.

**Reuse Recorded Resolution (`git rerere`)**:
When working on long-running feature branches, you may encounter the same conflicts repeatedly across multiple rebases. Enabling `rerere` tells Git to remember how you resolved a conflict and apply the same resolution automatically in the future:

```bash
git config --global rerere.enabled true
```


## ↩️ Undoing Changes & Disaster Recovery

Mistakes happen in software engineering. Git provides tools to safely back out of unintended changes, whether uncommitted or already committed.

### Discarding Changes with `git restore`

In modern Git (v2.23+), `git restore` replaces the overloaded `git checkout` command for discarding modifications:

```bash
# Discard uncommitted changes in working directory (restore file to last committed state)
git restore src/app.ts

# Discard all unstaged changes across entire repo
git restore .

# Unstage a file from Index without losing working directory modifications
git restore --staged src/app.ts

# Restore a specific file from another branch or commit
git restore --source=main src/config.ts
```

### The `git reset` Tri-State Explained

`git reset` moves the current branch pointer (HEAD) backward to a previous commit. It operates in three distinct modes:

```
┌──────────────┬────────────────────────┬──────────────────────┬────────────────────────┐
│  Reset Mode  │   HEAD Pointer Moved   │  Index (Staged Area) │   Working Directory    │
├──────────────┼────────────────────────┼──────────────────────┼────────────────────────┤
│   --soft     │          YES           │      PRESERVED       │       PRESERVED        │
│   --mixed    │          YES           │        RESET         │       PRESERVED        │
│   --hard     │          YES           │        RESET         │         RESET          │
└──────────────┴────────────────────────┴──────────────────────┴────────────────────────┘
```

#### 1. `git reset --soft HEAD~1`
Moves the branch pointer back 1 commit. The changes from that commit remain **staged** in your Index. Ideal for undoing a commit so you can amend files or rewrite the commit message.

#### 2. `git reset --mixed HEAD~1` (Default)
Moves the branch pointer back 1 commit and empties the staging area. All your code modifications remain safe on disk in your **working directory**, but are now unstaged.

#### 3. `git reset --hard HEAD~1`
Moves the branch pointer back 1 commit, clears the index, and overwrites your working directory files to match that commit. **Any uncommitted changes are discarded.**

### Safe Public Undos with `git revert`

If a bad commit has already been pushed to a remote repository shared with other developers, **do not reset or rewrite history**. Instead, create an inverse commit using `git revert`:

```bash
# Creates a new commit that records the exact opposite diff of the specified commit
git revert 8a3f2b1

# Revert a merge commit (must specify which parent line to keep: -m 1 or -m 2)
git revert -m 1 4c9e1a2
```

### Cleaning Untracked Files

```bash
# Dry run: Preview which untracked files will be purged
git clean -nd

# Remove untracked files and directories forcefully
git clean -fd

# Also remove files ignored by .gitignore
git clean -fdx
```

---

## 🛡️ The Safety Net: `git reflog` & Rescuing "Lost" Commits

Almost nothing in Git is permanently lost until garbage collection runs (usually after 30 to 90 days). If you accidentally ran `git reset --hard` or deleted a branch, **`git reflog` will save your day**.

### What is the Reflog?

The **Reference Log (`reflog`)** is a local journal that records every single change of the `HEAD` pointer (commits, checkouts, rebase steps, resets, merges).

```bash
git reflog
```

Example Reflog Output:
```text
8a3f2b1 (HEAD -> main) HEAD@{0}: reset: moving to HEAD~1
e4f5g6h HEAD@{1}: commit: feat(user): implement avatar uploads
7i8j9k0 HEAD@{2}: checkout: moving from feature/avatar to main
a1b2c3d HEAD@{3}: commit: chore: update dependencies
```

### Rescuing an Accidental Hard Reset

Suppose you committed crucial work in `HEAD@{1}` (`e4f5g6h`), but then accidentally ran `git reset --hard HEAD~1`, making the commit vanish from `git log`.

To rescue it:

```bash
# 1. Inspect the reflog to find the commit hash before the mistake
git reflog

# 2. Reset back to that exact commit point
git reset --hard HEAD@{1}
# or:
git reset --hard e4f5g6h
```

### Recovering a Deleted Branch

Suppose you deleted a branch `git branch -D feature/payment` and realized you still need its code:

```bash
# 1. Find the commit tip of the deleted branch in reflog
git reflog

# 2. Re-create the branch at that exact commit hash
git branch feature/payment e4f5g6h
```
Your branch and all its commits are instantly restored!


## 🌐 Remotes & Distributed Collaboration

### Managing Remotes

```bash
# List all configured remotes with fetch/push URLs
git remote -v

# Add a new remote repository
git remote add upstream https://github.com/original-owner/project.git

# Change an existing remote URL
git remote set-url origin git@github.com:manthanank/learn-git.git

# Remove a remote
git remote remove upstream
```

### Fetching vs Pulling

- `git fetch`: Downloads new commits, branches, and tags from the remote repository into your local `.git` store, but **does not touch your working directory or active branch**.
- `git pull`: Executes `git fetch` followed immediately by `git merge` (or `git rebase` if configured).

```bash
# Fetch from remote without merging
git fetch origin

# Pull with rebase (recommended for linear feature branch history)
git pull --rebase origin main

# Set upstream tracking branch on push
git push -u origin feature/auth
```

### Pushing Safely: `--force-with-lease`

When rebasing a private feature branch, you must force push the new commit hashes to the remote. **Never use plain `--force`**, which blindly overwrites the remote branch even if a teammate has pushed work in the interim.

Use `--force-with-lease`:

```bash
# Safe force push: Verifies your local knowledge of the remote ref matches the actual remote
git push --force-with-lease origin feature/auth
```
If someone else pushed commits to `feature/auth`, the push is safely rejected!

---

## 🔍 Advanced Inspection & History Navigation

### Mastering `git log`

```bash
# Visual commit graph with one line per commit
git log --graph --oneline --decorate --all

# Filter commits by author
git log --author="Manthan"

# Filter commits by commit message text
git log --grep="OAuth2"

# Filter commits modifying a specific file
git log --follow -p src/server.ts

# The Pickaxe Search (-S): Find commits that introduced or deleted a specific code string
git log -S "SECRET_TOKEN_V1" -p
```

### Code Archaeology with `git blame`

Identify who changed each line of a file, in which commit, and when:

```bash
# Blame lines 20 through 45 of a file
git blame -L 20,45 src/app.ts

# Ignore whitespace changes
git blame -w -L 20,45 src/app.ts
```

### Automated Bug Hunting with `git bisect`

When a bug exists in production and you don't know which of the last 100 commits introduced it, **`git bisect` uses binary search** to find the offending commit in `log2(N)` steps (~7 tests for 100 commits):

```bash
# 1. Start bisect
git bisect start

# 2. Mark current commit as broken
git bisect bad

# 3. Mark a known historical commit as good
git bisect good v1.0.0

# Git checks out the midpoint commit automatically. Test your application!
# If the bug exists:
git bisect bad
# If the bug does not exist:
git bisect good

# Repeat until Git pinpoints the exact culprit commit!
# Finish and return to starting branch:
git bisect reset
```

**Automate `git bisect` with automated test suites**:
```bash
git bisect start HEAD v1.0.0
# Runs test command on every midpoint automatically and pinpoints the bug commit in seconds!
git bisect run npm test
```

---

## 🛠️ Productivity Power Tools

### Stashing Changes

Save uncommitted changes temporarily without committing so you can switch branches or pull updates:

```bash
# Save working changes with an explanatory label
git stash push -m "WIP: customer table schema"

# List all stored stashes
git stash list

# Re-apply the most recent stash and remove it from the stash stack
git stash pop

# Apply stash without removing from stack
git stash apply stash@{0}

# Drop a specific stash
git stash drop stash@{0}

# Create a new branch directly from a stash
git stash branch feature/customer-table stash@{0}
```

### Concurrent Development with `git worktree`

Traditionally, to work on an urgent hotfix, you had to stash your current work, switch branches, and reinstall dependencies. **`git worktree` allows checking out multiple branches concurrently into distinct filesystem folders**:

```bash
# Add a new linked worktree for a hotfix in a parallel folder
git worktree add ../learn-git-hotfix hotfix/login-bug

# Now you can open ../learn-git-hotfix in another editor window!
# Both worktrees share the exact same .git database!

# List all active worktrees
git worktree list

# Remove worktree when done
git worktree remove ../learn-git-hotfix
```

### Monorepo Optimization: Sparse-Checkout & Shallow Clones

For massive repositories with gigabytes of data:

```bash
# Shallow Clone: Download only the most recent commit (fast CI builds)
git clone --depth 1 https://github.com/manthanank/learn-git.git

# Blob-less Partial Clone: Downloads commit history and trees, downloading file contents on-demand
git clone --filter=blob:none https://github.com/manthanank/learn-git.git

# Sparse-Checkout: Download only specific subdirectories
git sparse-checkout set packages/auth-service
```


## 🪝 Git Hooks & CI Automation

Git hooks are custom executable scripts triggered automatically by Git before or after core actions (committing, merging, pushing).

### Client-Side vs Server-Side Hooks

```
CLIENT-SIDE HOOKS (Run on developer workstation)
  ├── pre-commit       --> Lint staged files, run unit tests, check secrets
  ├── prepare-commit-msg
  ├── commit-msg       --> Validate Conventional Commit message formatting
  ├── post-commit      --> Send notifications
  └── pre-push         --> Run full end-to-end integration tests

SERVER-SIDE HOOKS (Run on Git server e.g. GitLab/Enterprise)
  ├── pre-receive      --> Reject pushes violating branch policies or security checks
  ├── update           --> Per-branch validation
  └── post-receive     --> Trigger webhooks, deployment pipelines
```

### Example Commit-Msg Hook

Create `.git/hooks/commit-msg` (executable with `chmod +x`):

```bash
#!/bin/sh
# Regex checking Conventional Commits format
commit_regex='^(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)(\([a-z0-9_-]+\))?: .+'
first_line=$(head -n1 "$1")

if ! echo "$first_line" | grep -Eq "$commit_regex"; then
    echo "❌ ERROR: Invalid commit message format."
    echo "Follow Conventional Commits: <type>(<scope>): <subject>"
    echo "Example: feat(auth): implement JWT refresh tokens"
    exit 1
fi
```

### Modern Hook Tooling: Husky & lint-staged

In team environments, `.git/hooks` are not committed to source control. Use **Husky** to share hooks across team members via `package.json`:

```bash
# Install Husky and lint-staged
npm install --save-dev husky lint-staged

# Initialize Husky
npx husky init
```

Configure `lint-staged` in `package.json`:
```json
{
  "lint-staged": {
    "*.{ts,tsx,js}": [
      "eslint --fix",
      "prettier --write"
    ]
  }
}
```

Add pre-commit hook in `.husky/pre-commit`:
```bash
npx lint-staged
npm test
```

---

## 🌳 Industry Workflows & Branching Strategies

Choosing the right branching workflow dictates team velocity, release frequency, and deployment stability:

### 1. GitHub Flow (Recommended for Web & SaaS)

A streamlined, lightweight workflow designed for teams deploying continuously (Continuous Delivery):

```
       ┌──────────────────────────────┐
       │     feature/user-profile     │  <-- Feature Branch
       └──────────────┬───────────────┘
      create branch   │           ▲
             ┌────────┘           │ pull request & code review
             ▼                    │
main:  ──────●────────────────────●──────> Deploy to Production Immediately!
```

**Rules**:
1. Anything in `main` is always deployable to production.
2. To work on something, branch off `main` with a descriptive name (`feature/`, `fix/`).
3. Commit locally and regularly push to the remote.
4. Open a Pull Request for feedback and discussion.
5. Merge into `main` after CI passes and review approval.
6. Deploy immediately to production.

### 2. Git Flow (For Versioned Software / Scheduled Releases)

Designed by Vincent Driessen for projects with strict scheduled release cycles (mobile apps, enterprise on-premise software):

```
master:   ─────────────────────●───────────────●── (Production Releases)
                              /               /
hotfix:               ───────●───────────────/   (Urgent production patches)
                             /               /
release:             ───────●───────────────/    (Stabilization before release)
                           /
develop:  ────●─────●─────●──────●────────────── (Active development integration)
             /     /
feature: ───●─────●                              (Topic branches)
```

Branches:
- `main` (production-ready releases with tags)
- `develop` (nightly integration branch)
- `feature/*` (branched from develop, merged into develop)
- `release/*` (branched from develop, merged into main AND develop)
- `hotfix/*` (branched from main, merged into main AND develop)

### 3. Trunk-Based Development (High Velocity)

Used by high-performing tech organizations (Google, Netflix, Meta). Developers merge small batches of code into the `trunk` (`main`) multiple times a day:
- Eliminates long-lived feature branches and merge hell.
- Relies heavily on **Feature Flags (Toggles)** to disable unfinished code in production.
- Requires high automated test coverage (>80%) and fast CI pipelines (<5 minutes).

---

## 🤝 Pull Requests & Code Review Etiquette

1. **Keep PRs Small**: PRs under 400 lines of code receive significantly deeper, more thorough reviews with 4x fewer bugs escaping to production.
2. **Self-Review Before Requesting**: Review your own diff on GitHub before requesting peers to catch obvious mistakes.
3. **Write Meaningful PR Descriptions**: Detail *why* the change was made, *what* alternatives were considered, and provide before/after screenshots for UI adjustments.
4. **Constructive Feedback**: Comment on the code, not the person. Suggest concrete alternative implementations rather than generic criticism.


## 🎯 Git Interview Questions & Answers

### Beginner Questions

#### 1. What is the fundamental difference between Git and GitHub?
Git is an open-source distributed version control system running locally on your computer that tracks file changes over time. GitHub is a cloud-based hosting platform for Git repositories that provides web-based collaboration tools (Pull Requests, Issue Tracking, CI/CD Actions, Project Boards).

#### 2. What does `git init` do?
`git init` initializes a new, empty Git repository or reinitializes an existing one. It creates the hidden `.git` directory containing the object database, reference pointers (`HEAD`), and configuration files.

#### 3. What are the three states files can reside in within Git?
1. **Modified**: Changed in your working tree on disk, but not yet staged.
2. **Staged**: Marked in its current version to go into the next commit snapshot (in the Index).
3. **Committed**: Safely stored in the local Git database (`.git/objects`).

#### 4. What is the difference between `git add .` and `git add -A`?
- `git add .` stages all new and modified files in the current directory and its subdirectories (in older Git versions, it did not track file deletions).
- `git add -A` stages all modifications, additions, and deletions across the entire repository regardless of current working directory location.

#### 5. How do you view the commit history?
Using `git log`. You can format it compactly using `git log --oneline --graph`.

#### 6. What is a "detached HEAD" state?
A detached HEAD state occurs when `HEAD` points directly to a specific commit hash rather than a named branch pointer. Any new commits made in this state will not belong to any branch and will be orphaned once you switch branches, unless explicitly saved to a new branch (`git switch -c new-branch`).

#### 7. What is the difference between `git status` and `git diff`?
`git status` tells you *which* files have been created, modified, staged, or untracked. `git diff` shows the exact line-by-line code changes within those files.

#### 8. How do you discard unstaged changes in a file?
Using `git restore <filename>` (or legacy `git checkout -- <filename>`).

#### 9. What is a `.gitignore` file and how does it work?
A text file specifying patterns of files and directories that Git should intentionally untrack and ignore (such as `node_modules/`, build artifacts, `.env` secret keys, and OS temporary files).

#### 10. What is a remote in Git?
A remote is a reference to a hosted version of your repository on the internet or network (such as GitHub, GitLab, or Bitbucket), typically designated as `origin`.

---

### Intermediate Questions

#### 11. What is the difference between `git merge` and `git rebase`?
- `git merge` combines branches by creating a new 3-way merge commit with two parents. It preserves the complete, true chronological history of both branches exactly as they occurred.
- `git rebase` takes the commits from the current branch and replays them one by one on top of the target branch tip, creating a clean, completely linear commit history.

#### 12. What is the difference between `git pull` and `git fetch`?
`git fetch` downloads all new commits, branches, and tags from the remote repository without altering your working directory or active branch. `git pull` executes `git fetch` followed immediately by `git merge FETCH_HEAD` (or `git rebase` if configured).

#### 13. How does `git stash` work internally?
`git stash` creates two special commit objects in `.git/objects`: one for your staged changes (Index) and another for your unstaged changes, pointing back to the current commit. It then reverts your working directory to match `HEAD`.

#### 14. What is the difference between `git reset --soft`, `--mixed`, and `--hard`?
- `--soft`: Moves `HEAD` pointer backward; keeps changes **staged** in the Index.
- `--mixed` (default): Moves `HEAD` pointer backward; empties the Index, but preserves changes in your **working directory** as unstaged.
- `--hard`: Moves `HEAD` pointer backward; empties the Index AND overwrites your working directory files, discarding all uncommitted changes.

#### 15. What is `git cherry-pick` and when should it be used?
`git cherry-pick <commit-hash>` applies the changes introduced by a specific commit from another branch directly onto your current branch, generating a new commit with a new SHA hash. Useful for porting a bug fix or feature from one branch to another without merging the entire branch.

#### 16. What is `git revert` and why is it preferred over `git reset` for public branches?
`git revert` creates a brand-new commit that records the exact opposite diff of a target commit. It does not rewrite or erase existing history, making it completely safe for shared branches where rewriting history with `git reset` would cause divergence issues for other collaborators.

#### 17. How do you resolve a merge conflict?
1. Open the conflicting files and locate the conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`).
2. Manually adjust the code to the desired final state and delete the markers.
3. Stage the resolved files with `git add <file>`.
4. Conclude the merge with `git commit` or `git merge --continue`.

#### 18. What is `git reflog` and how does it prevent data loss?
`git reflog` (reference log) records every movement of `HEAD` on your local machine over the past 30 to 90 days. Even if a commit is "lost" via `git reset --hard` or a deleted branch, its SHA hash remains recorded in the reflog and can be restored using `git reset --hard <HEAD@{n}>`.

#### 19. What is the purpose of `git checkout -b <branch>` vs `git switch -c <branch>`?
In Git 2.23, `git switch` was introduced to separate the branch management duties from `git checkout`, which was previously overloaded with both switching branches and restoring files. `git switch -c` explicitly creates and switches branches.

#### 20. What is `git clean`?
`git clean` removes untracked files from the working tree. `git clean -fd` forcefully deletes untracked files and directories.

---

### Senior & Architectural Questions

#### 21. Explain the 4 internal object types in Git and how they relate to each other.
Git uses four object types stored in `.git/objects/`:
1. **Blob**: Stores raw binary or text file contents, indexed strictly by the SHA hash of its content.
2. **Tree**: A directory node mapping file names, permissions, and sub-directories to child blob and tree hashes.
3. **Commit**: A snapshot node pointing to a root tree hash, parent commit hashes, author/committer metadata, and the message.
4. **Annotated Tag**: A permanent pointer to a specific commit containing a tagger message and cryptographic signature.

#### 22. What is a Directed Acyclic Graph (DAG) and how does Git use it?
Git models repository history as a DAG where:
- **Vertices (Nodes)** are commits.
- **Edges (Directed Arrows)** point backwards from child commits to their parent commits.
- **Acyclic** means history cannot loop back on itself.
This mathematical structure guarantees historical immutability, facilitates fast ancestor testing, and enables branch topology operations (rebasing, merging, cherry-picking).

#### 23. What is the difference between `git push --force` and `git push --force-with-lease`?
`--force` blindly overwrites the remote branch pointer with your local pointer, erasing any commits that teammates pushed to the remote in the meantime. `--force-with-lease` only allows the force push if your local remote-tracking branch (`origin/feature`) matches the actual state on the remote server, preventing accidental destruction of coworkers' pushed work.

#### 24. What is `git rerere` and how does it streamline large refactors?
`git rerere` stands for "Reuse Recorded Resolution". When enabled, Git saves snapshots of merge conflict pre-images and post-images. When the same conflict occurs during subsequent rebases or merges, Git automatically resolves the conflict using the recorded resolution.

#### 25. How do `git worktree` instances operate under the hood?
A linked worktree allows checking out multiple branches simultaneously in separate filesystem directories while sharing the exact same underlying `.git` object database and config. Each worktree has its own dedicated `index`, `HEAD`, and `logs/HEAD` stored under `.git/worktrees/<name>/`.

---

## 📑 Comprehensive Git Cheat Sheet

### Everyday Commands Reference

```bash
# Setup
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# Basic Flow
git status -s               # Compact status
git add <file>              # Stage file
git add -A                  # Stage all changes
git commit -m "feat: msg"   # Commit staged changes
git push origin <branch>    # Push to remote

# Branching & Switching
git branch                  # List local branches
git switch -c <branch>      # Create and switch branch
git switch <branch>         # Switch branch
git merge <branch>          # Merge branch into current

# Inspection
git log --oneline --graph   # Visual compact commit tree
git diff                    # Unstaged modifications
git diff --staged           # Staged modifications
git blame <file>            # Line-by-line author history
```

### Emergency Rescue Commands

| Problem | Emergency Solution |
| :--- | :--- |
| Discard unstaged changes in a file | `git restore <file>` |
| Unstage a file without losing code | `git restore --staged <file>` |
| Undo last commit, keep changes staged | `git reset --soft HEAD~1` |
| Undo last commit, keep changes unstaged | `git reset --mixed HEAD~1` |
| Accidental `git reset --hard` | Run `git reflog`, find SHA, run `git reset --hard HEAD@{n}` |
| Recover an accidentally deleted branch | Run `git reflog`, find tip SHA, run `git branch <branch-name> <SHA>` |
| Abort a disastrous merge | `git merge --abort` |
| Abort a stuck rebase | `git rebase --abort` |
| Undo a public commit safely | `git revert <commit-hash>` |

---

## 🤝 Community & Contributing

Contributions, issues, and feature requests are welcome!

1. Fork the Project (`https://github.com/manthanank/learn-git/fork`)
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'feat: add AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

Please make sure to read the [Contributing Guide](CONTRIBUTING.md) and [Code of Conduct](CODE_OF_CONDUCT.md).

---

## 👤 Author & Sponsorship

**Manthan Ankolekar**

- GitHub: [@manthanank](https://github.com/manthanank)
- Website: [manthanank.github.io](https://manthanank.github.io)
- LinkedIn: [Manthan Ankolekar](https://www.linkedin.com/in/manthanank/)

<div align="center">

If this curriculum or project helped you master Git, please consider supporting my work:

<a href="https://www.buymeacoffee.com/manthanank">
  <img src="public/bmc-button.svg" alt="Buy Me A Coffee" width="200">
</a>

<br/><br/>

⭐ **Star this repository** if you found it valuable!

</div>



### Complete Git Power-User Recipes & Production Code Examples

#### 1. Interactive Rebase (`git rebase -i`): Cleaning Up History Like a Senior Engineer
Interactive rebase rewrites local branch history before opening a pull request.

```bash
# Start interactive rebase for the last 4 commits
git rebase -i HEAD~4
```

An editor opens with commands:
```text
pick e4a1b2c feat(auth): add login endpoint
squash a1b2c3d fix(auth): fix typo in token expiration
squash f3e2d1c test(auth): add unit tests for JWT validator
reword 9d8c7b6 docs(auth): document authorization header format

# Commands:
# p, pick = use commit
# r, reword = use commit, but edit the commit message
# e, edit = use commit, but stop for amending
# s, squash = meld into previous commit
# f, fixup = like "squash", but discard this commit's log message
# d, drop = remove commit
```

**Step-by-Step Scenario: Splitting a single large commit into two:**
```bash
# 1. Mark the target commit with 'edit' (e) during git rebase -i
# 2. When Git pauses at the commit, unstage all files while preserving work in working tree:
git reset HEAD~1

# 3. Stage and commit the first logical chunk:
git add src/api/auth.ts
git commit -m "feat(auth): implement authentication core logic"

# 4. Stage and commit the second logical chunk:
git add src/api/auth.test.ts
git commit -m "test(auth): add unit test coverage for auth endpoints"

# 5. Continue the rebase:
git rebase --continue
```

---

#### 2. Production Git Hooks: Zero-Dependency Automated Quality Gates
Git hooks live in `.git/hooks/` and execute at critical points in the VCS lifecycle.

**`pre-commit` Hook (Prevent Secret Leaks & Lint):**
```bash
#!/bin/sh
# .git/hooks/pre-commit

echo "[pre-commit] Scanning for potential secrets..."

# Check for accidental AWS keys, GitHub tokens, or private RSA keys
if git diff --cached | grep -E "AKIA[0-9A-Z]{16}|ghp_[0-9a-zA-Z]{36}|-----BEGIN RSA PRIVATE KEY-----" > /dev/null; then
  echo "[0;31m[ERROR] Detected high-entropy secret token or private key in staged files![0m"
  echo "Commit aborted to prevent credential leak."
  exit 1
fi

echo "[pre-commit] Running typecheck and linter..."
npm run typecheck && npm run lint
if [ $? -ne 0 ]; then
  echo "[0;31m[ERROR] Type check or linting failed. Fix issues before committing.[0m"
  exit 1
fi

echo "[pre-commit] Checks passed successfully."
exit 0
```

**`commit-msg` Hook (Enforce Conventional Commits):**
```bash
#!/bin/sh
# .git/hooks/commit-msg

COMMIT_MSG_FILE=$1
COMMIT_MSG=$(cat "$COMMIT_MSG_FILE")

PATTERN="^(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)(\([a-z0-9_-]+\))?: .{1,80}"

if ! echo "$COMMIT_MSG" | grep -Eq "$PATTERN"; then
  echo "[0;31m[ERROR] Invalid commit message format![0m"
  echo "Format must follow Conventional Commits:"
  echo "  <type>(<optional scope>): <subject>"
  echo "Example:"
  echo "  feat(auth): implement oauth2 refresh token rotation"
  exit 1
fi
```

---

#### 3. Git Worktrees: Working on Multiple Branches Without Context-Switching
Instead of `git stash` and switching branches in the same folder, Git Worktrees allow checking out multiple branches into separate sibling directories simultaneously.

```bash
# View active worktrees
git worktree list

# Create a new worktree in a separate directory linked to an urgent hotfix branch
git worktree add ../hotfix-payment-gateway main -b hotfix/payment-timeout

# Now you have two independent directories open side-by-side in your IDE:
# Directory 1: /projects/learn-git (on feature/long-running-work)
# Directory 2: /projects/hotfix-payment-gateway (on hotfix/payment-timeout)

# Inside the hotfix folder, make and push your fix:
cd ../hotfix-payment-gateway
git commit -am "fix(payment): increase gateway read timeout to 15s"
git push origin hotfix/payment-timeout

# Once merged, cleanly delete the worktree without touching main repository history:
cd ../learn-git
git worktree remove ../hotfix-payment-gateway
```

---

#### 4. Git Bisect: Automated Binary Search Bug Isolation
Automatically find the exact commit that introduced a regression using an executable script.

```bash
# 1. Start bisect
git bisect start

# 2. Tell git that the current commit is broken
git bisect bad

# 3. Tell git a known good commit from 2 weeks ago
git bisect good v2.1.0

# 4. Automate testing across all intermediate commits:
# Git checks out intermediate commits automatically and runs the command.
# If command returns 0 -> good. If command returns 1 -> bad.
git bisect run npm test

# Output will print:
# e4d98a21f7 is the first bad commit
# Author: Alex <alex@example.com>
# Date: Tue Jun 10 14:22:10 2025
#     perf(cache): change eviction policy to LFU

# 5. Reset back to original branch state:
git bisect reset
```

---

#### 5. Disaster Recovery: Recovering "Permanently" Deleted Branches & Commits
Git almost never deletes committed data immediately. Dangling commits remain in the object database for up to 30 days.

```bash
# Disaster Scenario: You accidentally ran git branch -D feature-important
# 1. Inspect the reflog:
git reflog

# Output:
# 7c9a12b HEAD@{0}: checkout: moving from feature-important to main
# 3b4c5d6 HEAD@{1}: commit: complete complex stripe webhook integration

# 2. Re-create the deleted branch instantly from the commit hash:
git branch feature-important 3b4c5d6

# Disaster Scenario: You ran git reset --hard HEAD~10 and lost 10 commits
# 1. Find the commit before the reset in HEAD reflog:
git reflog show HEAD

# 2. Point your current branch back to the exact commit:
git reset --hard HEAD@{1}

# Disaster Scenario: Stashed code was dropped by accident (git stash drop)
# 1. Search for orphaned stash commits with git fsck:
git fsck --unreachable | grep commit | cut -d ' ' -f 3 | xargs git log --merges --no-walk --grep="WIP on"

# 2. Restore the dropped stash commit:
git stash apply <commit-hash-from-fsck>
```
