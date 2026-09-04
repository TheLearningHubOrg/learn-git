# Git Learning & CLI Tooling Guidelines

## Project Standards & Philosophy
- Provide clean, clear, and comprehensive Git learning materials, cheat sheets, and architectural diagrams.
- Support modern Git best practices: Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`, etc.), atomic commits, rebasing over messy merge commits for feature branches, and branch protection strategies.
- Maintain a fully tested TypeScript educational sandbox and CLI validator for Git workflows and commit validation.

## Code & Quality Guidelines
- Use strict TypeScript 5.x for application code and tooling.
- Unit test all utilities with Vitest (`npm test`).
- Ensure code builds without errors via `npm run build` (`tsc`).
- Format all files with Prettier (2 spaces indentation).
