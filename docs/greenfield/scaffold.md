---
version: 1
status: approved
inputs: [architecture]
---

# Scaffold — project-management skeleton

## Layout

```
api/                 openapi.yaml (API 계약의 기준, ADR-004)
backend/             Go 모듈 (Gin)
  cmd/               실행 진입점
  internal/          애플리케이션 코드
  db/migrations/core/  skeleton 마이그레이션
  db/migrations/app/   fork 전용 마이그레이션 (core 이후 실행)
  db/queries/core/     skeleton sqlc 쿼리
  db/queries/app/      fork 전용 sqlc 쿼리
frontend/            SvelteKit SPA (Bun)
deploy/              docker-compose.yml, Dockerfile들
scripts/             보조 스크립트
docs/                greenfield 문서
Makefile             setup / check / run / dev 진입점
```

## Toolchain

| Concern | Choice | Reason / ADR |
|---|---|---|
| Backend runtime | Go + Gin | ADR-001 |
| Frontend runtime/패키지 매니저 | SvelteKit SPA, Bun (`bun.lock` 커밋; npm으로 되돌릴 수 있게 `package.json` 스크립트는 Bun 비종속) | ADR-002, 사용자 선택 |
| DB / 마이그레이션 / 쿼리 | PostgreSQL, golang-migrate, sqlc | ADR-003 |
| API 계약 | `api/openapi.yaml` 먼저 작성, Go는 `oapi-codegen`, TS는 `openapi-typescript` | ADR-004 |
| fork 확장 분리 | `core/`와 `app/` 디렉터리로 분리, 마이그레이션은 core → app 순서로 실행 | ADR-003, architecture M4 점검 |
| Formatter / linter (Go) | `gofmt` + `golangci-lint` | 사용자 확인 |
| Formatter / linter (Frontend) | Prettier + ESLint + `svelte-check` | 사용자 확인 |
| Test runner | Go: `go test`, Frontend: `bun test` | 각 런타임의 기본 도구 |
| 배포 | docker compose 기본, 로컬 기동은 별도 | ADR-007 |

## Commands

| Command | Runs | Expected result |
|---|---|---|
| `make setup` | Go 모듈 다운로드, `bun install`, 도구 설치(golangci-lint, golang-migrate, oapi-codegen). Bun이 없으면 설치 안내만 출력 | 오류 없이 종료 |
| `make check` | `gofmt` 확인 + `golangci-lint` + `go test` + Prettier/ESLint/`svelte-check` + `bun test` | 포맷, 린트, 테스트 통과 (빈 skeleton에서는 사소한 테스트 1개씩) |
| `make run` | `docker compose up`으로 backend, frontend, PostgreSQL 기동 | backend `/healthz`가 200을 반환 |
| `make dev` | 로컬 프로세스로 backend와 frontend 기동 (PostgreSQL은 compose) | 개발용, 핫 리로드 |

## Conventions
- Branches: `<type>/<slug>` (예: `feat/project-crud`, `docs/greenfield-scaffold`). `main`에는 직접 커밋하지 않는다.
- Commits: Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`).

## Changelog
- v1: initial scaffold.
