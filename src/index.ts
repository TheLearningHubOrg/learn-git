/**
 * Learn Git - Core Architecture Simulator & Conventional Commit Validator
 */

// 1. Conventional Commits Specification Validator
export interface CommitValidationResult {
  valid: boolean;
  type?: string;
  scope?: string;
  description?: string;
  isBreaking: boolean;
  errors: string[];
}

export const CONVENTIONAL_TYPES = [
  'feat',
  'fix',
  'docs',
  'style',
  'refactor',
  'perf',
  'test',
  'build',
  'ci',
  'chore',
  'revert'
] as const;

export type ConventionalType = (typeof CONVENTIONAL_TYPES)[number];

export function validateConventionalCommit(message: string): CommitValidationResult {
  const errors: string[] = [];
  const trimmed = message.trim();

  if (!trimmed) {
    return { valid: false, isBreaking: false, errors: ['Commit message cannot be empty'] };
  }

  // Regex pattern matching: type(scope)!: description
  const regex = /^(\w+)(?:\(([^)]+)\))?(!)?:\s+(.+)$/;
  const match = trimmed.split('\n')[0]?.match(regex);

  if (!match) {
    return {
      valid: false,
      isBreaking: false,
      errors: [
        'Invalid header format. Expected "<type>(<scope>): <description>" or "<type>: <description>"'
      ]
    };
  }

  const [, type, scope, breakingBang, description] = match;
  const isBreaking = Boolean(breakingBang || trimmed.includes('BREAKING CHANGE:'));

  if (!CONVENTIONAL_TYPES.includes(type as ConventionalType)) {
    errors.push(
      `Invalid commit type "${type}". Allowed types: ${CONVENTIONAL_TYPES.join(', ')}`
    );
  }

  if (description && description.length > 72) {
    errors.push(`Header description exceeds 72 characters (length: ${description.length})`);
  }

  if (description && description.endsWith('.')) {
    errors.push('Commit subject must not end with a period');
  }

  return {
    valid: errors.length === 0,
    type,
    scope: scope || undefined,
    description,
    isBreaking,
    errors
  };
}

// 2. Git Directed Acyclic Graph (DAG) Simulation
export interface GitCommitNode {
  hash: string;
  message: string;
  author: string;
  parentHashes: string[];
  treeHash: string;
  timestamp: Date;
}

export class GitDagSimulator {
  private commits: Map<string, GitCommitNode> = new Map();
  private branches: Map<string, string> = new Map();
  private currentHead: string = 'main'; // branch name or detached commit hash
  private isDetachedHead: boolean = false;

  constructor() {
    this.branches.set('main', '');
  }

  // Generate a mock SHA-1 hash
  private generateHash(content: string): string {
    let hash = 0;
    for (let i = 0; i < content.length; i++) {
      hash = (hash << 5) - hash + content.charCodeAt(i);
      hash |= 0;
    }
    const hex = Math.abs(hash).toString(16).padStart(8, '0');
    return hex.repeat(5).substring(0, 40);
  }

  commit(message: string, author = 'Manthan Ankolekar'): GitCommitNode {
    const parent = this.getHeadCommitHash();
    const parentHashes = parent ? [parent] : [];
    const timestamp = new Date();
    const treeHash = this.generateHash(`tree-${message}-${timestamp.toISOString()}`);
    const hash = this.generateHash(`commit-${message}-${parentHashes.join(',')}-${timestamp.toISOString()}`);

    const node: GitCommitNode = {
      hash,
      message,
      author,
      parentHashes,
      treeHash,
      timestamp
    };

    this.commits.set(hash, node);

    if (this.isDetachedHead) {
      this.currentHead = hash;
    } else {
      this.branches.set(this.currentHead, hash);
    }

    return node;
  }

  createBranch(name: string): boolean {
    if (this.branches.has(name)) return false;
    const currentHash = this.getHeadCommitHash();
    this.branches.set(name, currentHash || '');
    return true;
  }

  checkout(branchOrHash: string): boolean {
    if (this.branches.has(branchOrHash)) {
      this.currentHead = branchOrHash;
      this.isDetachedHead = false;
      return true;
    }
    if (this.commits.has(branchOrHash)) {
      this.currentHead = branchOrHash;
      this.isDetachedHead = true;
      return true;
    }
    return false;
  }

  getHeadCommitHash(): string | undefined {
    if (this.isDetachedHead) {
      return this.currentHead || undefined;
    }
    return this.branches.get(this.currentHead) || undefined;
  }

  getBranchTip(branchName: string): string | undefined {
    return this.branches.get(branchName);
  }

  getCommit(hash: string): GitCommitNode | undefined {
    return this.commits.get(hash);
  }

  getCommitHistory(startHash?: string): GitCommitNode[] {
    const history: GitCommitNode[] = [];
    let current = startHash || this.getHeadCommitHash();

    while (current) {
      const node = this.commits.get(current);
      if (!node) break;
      history.push(node);
      current = node.parentHashes[0];
    }

    return history;
  }

  mergeFastForward(targetBranch: string): boolean {
    const currentTip = this.getHeadCommitHash();
    const targetTip = this.getBranchTip(targetBranch);
    if (!targetTip) return false;

    // Check if current tip is in target history
    const targetHistory = this.getCommitHistory(targetTip).map((c) => c.hash);
    if (currentTip && !targetHistory.includes(currentTip)) {
      return false; // Requires 3-way merge
    }

    if (!this.isDetachedHead) {
      this.branches.set(this.currentHead, targetTip);
    }
    return true;
  }
}

// CLI Demo Runner
export function main() {
  console.log('🚀 Learn Git - Architecture & Conventional Commits Simulator');

  // Test Conventional Commit
  const msg = 'feat(auth): implement OAuth2 token refresh flow';
  const result = validateConventionalCommit(msg);
  console.log(`\nValidating: "${msg}" -> Valid: ${result.valid}`);

  // Test DAG Simulator
  const git = new GitDagSimulator();
  const c1 = git.commit('Initial repository structure');
  console.log(`Commit 1: ${c1.hash.slice(0, 7)} - ${c1.message}`);

  git.createBranch('feature/user-profile');
  git.checkout('feature/user-profile');
  const c2 = git.commit('Add user profile component');
  console.log(`Commit 2 (feature): ${c2.hash.slice(0, 7)} - ${c2.message}`);

  git.checkout('main');
  git.mergeFastForward('feature/user-profile');
  console.log(`Fast-forwarded main to ${git.getHeadCommitHash()?.slice(0, 7)}`);
}

if (process.env.NODE_ENV !== 'test') {
  main();
}
