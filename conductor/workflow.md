# Workflow

## TDD Policy

**Flexible** — tests recommended for complex logic, not required to block implementation. For bash scripts, prefer integration-style smoke tests over unit tests.

## Commit Strategy

**Conventional Commits**

- `feat:` — new feature or capability
- `fix:` — bug fix
- `chore:` — maintenance, deps, config
- `docs:` — documentation only
- `refactor:` — code change that neither fixes a bug nor adds a feature

## Code Review

Optional / self-review OK. This is a solo-maintained tool.

## Verification Checkpoints

Manual verification required only at **track completion**. No per-task or per-phase check-ins required.

## Task Lifecycle

1. Create track with `/conductor:new-track`
2. Implement tasks from the track plan
3. Verify at track completion
4. Commit with conventional commit message
