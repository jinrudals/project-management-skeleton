---
version: 1
status: approved
inputs: [architecture, todo/M1]
---

# Handoff — superpowers — M1

You are continuing a project whose planning is finished and approved. Do not
redo planning.

## Read first
- `docs/greenfield/vision.md`
- `docs/greenfield/roadmap.md`
- `docs/greenfield/architecture.md` and `docs/greenfield/adr/`
- `docs/greenfield/scaffold.md` and `docs/greenfield/harness.md`
- `docs/greenfield/todo/M1.md`
- `AGENTS.md`

## Settled
- Backend: Go + Gin (ADR-001). Frontend: SvelteKit SPA mode with Bun (ADR-002). PostgreSQL + sqlc + golang-migrate (ADR-003). REST(JSON) with `api/openapi.yaml` written first, `oapi-codegen` for Go and `openapi-typescript` for TypeScript (ADR-004). Project hierarchy is an N:M relation table (ADR-005). Monorepo (ADR-006). docker compose is the default way to run; local scripts for development; images follow 12-factor (ADR-007).
- Skeleton-owned migrations and sqlc queries live in `core/`; fork-specific ones go in `app/`.
- Out of scope (non-goals): running Jenkins or pipelines, a Jenkins plugin, system-specific business logic such as Regression or Quality Check, a generic framework or plugin system, and tools that merge several systems' databases.
- Out of scope for M1: the verification-unit ordering graph and Admin screen (M2), authentication (M3), fork migration procedure and the 3-day check (M4).
- Do not re-ask any of the above.

## Tasks (M1)
- T-M1-1: repository skeleton with `backend/`, `frontend/`, deploy directory and minimal run commands; done-when: `make check` passes. Already implemented by the scaffold stage: verify it, then mark it `done` in `todo/M1.md`.
- T-M1-2: initial PostgreSQL + golang-migrate migration (project, relation, verification unit, applied target, run batch, result tables); deps: T-M1-1; done-when: migration up and down run without errors.
- T-M1-3: sqlc queries and project CRUD API; deps: T-M1-2; done-when: create, read, update and delete API tests pass.
- T-M1-4: project relation API that rejects cycles; deps: T-M1-3; done-when: tests pass showing a cyclic relation is rejected and a valid one is accepted.
- T-M1-5: verification unit CRUD API; deps: T-M1-2; done-when: CRUD tests pass.
- T-M1-6: applied target API (project × verification unit); deps: T-M1-3, T-M1-5; done-when: link and unlink tests pass.
- T-M1-7: run batch with a per-project number; deps: T-M1-3; done-when: numbers increase without duplicates within a project.
- T-M1-8: result upload API and result storage; deps: T-M1-6, T-M1-7; done-when: uploading with curl stores the result and it can be read back.
- T-M1-9: OpenAPI spec and generated types; deps: T-M1-8; done-when: frontend types are generated from the spec.
- T-M1-10: view screen for the project hierarchy; deps: T-M1-4, T-M1-9; done-when: the hierarchy tree is shown at its own URL.
- T-M1-11: view screen for run batches and results; deps: T-M1-8, T-M1-9, T-M1-10; done-when: an uploaded result is visible at its URL.
- T-M1-12: docker compose start and full-flow check; deps: T-M1-11; done-when: on a clean machine `docker compose up`, a curl upload and viewing it in the screen all succeed.

## Start
Begin at `writing-plans` with the tasks above; skip brainstorming.

## Rules
- Never edit `vision.md`, `roadmap.md` or `architecture.md`; scope changes go through `greenfield-change`.
- A task is done only when its `done-when:` passes; then update its status in `docs/greenfield/todo/M1.md`.
- Run `make check` (from `scaffold.md`) before reporting a task done.
- Follow `AGENTS.md`: never commit or push to `main`; work in a worktree and open a pull request.

## Changelog
- v1: initial handoff.
