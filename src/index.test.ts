import { describe, it, expect } from 'vitest';
import {
  validateConventionalCommit,
  GitDagSimulator,
  CONVENTIONAL_TYPES
} from './index.js';

describe('Conventional Commits Validator', () => {
  it('validates a correct conventional commit message without scope', () => {
    const res = validateConventionalCommit('feat: add user authentication endpoint');
    expect(res.valid).toBe(true);
    expect(res.type).toBe('feat');
    expect(res.scope).toBeUndefined();
    expect(res.isBreaking).toBe(false);
  });

  it('validates a correct conventional commit with scope', () => {
    const res = validateConventionalCommit('fix(api): resolve CORS preflight header mismatch');
    expect(res.valid).toBe(true);
    expect(res.type).toBe('fix');
    expect(res.scope).toBe('api');
    expect(res.isBreaking).toBe(false);
  });

  it('identifies breaking change with bang (!)', () => {
    const res = validateConventionalCommit('refactor(router)!: drop support for legacy v1 endpoints');
    expect(res.valid).toBe(true);
    expect(res.isBreaking).toBe(true);
  });

  it('rejects invalid commit types', () => {
    const res = validateConventionalCommit('randomtype: doing something');
    expect(res.valid).toBe(false);
    expect(res.errors[0]).toContain('Invalid commit type');
  });

  it('rejects empty commit message', () => {
    const res = validateConventionalCommit('');
    expect(res.valid).toBe(false);
    expect(res.errors[0]).toContain('cannot be empty');
  });

  it('rejects subjects ending with a period', () => {
    const res = validateConventionalCommit('docs: update installation instructions.');
    expect(res.valid).toBe(false);
    expect(res.errors[0]).toContain('must not end with a period');
  });
});

describe('Git Directed Acyclic Graph (DAG) Simulator', () => {
  it('initializes repository on main branch with clean state', () => {
    const git = new GitDagSimulator();
    expect(git.getHeadCommitHash()).toBeUndefined();
  });

  it('creates commits and updates branch tip', () => {
    const git = new GitDagSimulator();
    const c1 = git.commit('chore: init repo');

    expect(c1.hash).toHaveLength(40);
    expect(c1.parentHashes).toHaveLength(0);
    expect(git.getHeadCommitHash()).toBe(c1.hash);

    const c2 = git.commit('feat: add first feature');
    expect(c2.parentHashes).toEqual([c1.hash]);
    expect(git.getHeadCommitHash()).toBe(c2.hash);

    const history = git.getCommitHistory();
    expect(history).toHaveLength(2);
    expect(history[0]?.hash).toBe(c2.hash);
    expect(history[1]?.hash).toBe(c1.hash);
  });

  it('handles branching and fast-forward merges', () => {
    const git = new GitDagSimulator();
    const c1 = git.commit('Initial commit');

    const branchCreated = git.createBranch('feature/auth');
    expect(branchCreated).toBe(true);

    git.checkout('feature/auth');
    const c2 = git.commit('Add OAuth2 login');
    expect(git.getHeadCommitHash()).toBe(c2.hash);
    expect(git.getBranchTip('main')).toBe(c1.hash);

    git.checkout('main');
    expect(git.getHeadCommitHash()).toBe(c1.hash);

    const merged = git.mergeFastForward('feature/auth');
    expect(merged).toBe(true);
    expect(git.getHeadCommitHash()).toBe(c2.hash);
  });

  it('supports detached HEAD checkout', () => {
    const git = new GitDagSimulator();
    const c1 = git.commit('Commit 1');
    const c2 = git.commit('Commit 2');

    const checkedOut = git.checkout(c1.hash);
    expect(checkedOut).toBe(true);
    expect(git.getHeadCommitHash()).toBe(c1.hash);

    // Branch main should still be pointing to c2
    expect(git.getBranchTip('main')).toBe(c2.hash);
  });
});
