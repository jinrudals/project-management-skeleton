# Agent instructions

Single source of truth for coding agents in this repository.

## Commands

Defined in `docs/greenfield/scaffold.md`; use them as is.

- `make setup` — install dependencies, tools and git hooks
- `make check` — format, lint and tests; must pass before every commit
- `make run` — start backend, frontend and PostgreSQL with docker compose

## Rules

Each rule is enforced by the listed mechanism or marked advisory (see `docs/greenfield/harness.md`).

1. Never commit or push to `main`. Work in a git worktree (`git worktree add .worktrees/<dir> -b <branch>`). Enforced by: lefthook pre-push, GitHub branch protection.
2. Run `make check` before committing. Enforced by: lefthook pre-commit, CI.
3. Do not edit generated files (`frontend/src/lib/api/schema.d.ts`, sqlc and oapi-codegen output). Change `api/openapi.yaml` or the SQL and regenerate. Enforced by: CI regeneration diff.
4. Change the API in `api/openapi.yaml` first (ADR-004). Advisory.
5. Change the database only with SQL migrations in `backend/db/migrations/core/`; no ORM and no AutoMigrate (ADR-003). Advisory.
6. `core/` is skeleton-only; system-specific changes go in `app/`. Advisory.
7. Use Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`). Enforced by: lefthook commit-msg.
8. Do not edit approved documents in `docs/greenfield/` or `accepted` ADRs directly; use `greenfield-change` or a new ADR. Enforced by: CI `scripts/check_artifacts.py` (detecting edits to existing ADRs is advisory).
9. Never commit secrets. Enforced by: gitleaks (lefthook pre-commit, CI).

## Architecture

Decisions live in `docs/greenfield/adr/`: Go + Gin, SvelteKit SPA, PostgreSQL + sqlc + golang-migrate, REST + OpenAPI, monorepo, docker compose.

## Repository setup (manual, once)

In GitHub: Settings → Branches → protect `main`, require pull requests and the `CI` status check.

## Maintenance

`scripts/check_artifacts.py` and `scripts/frontmatter.py` are copies from `~/.agents/skills/using-greenfield/scripts/`; re-copy them when the originals change.
