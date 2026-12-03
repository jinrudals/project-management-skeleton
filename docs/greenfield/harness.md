---
version: 1
status: approved
inputs: [architecture, scaffold]
---

# Harness — project-management skeleton

## Agent products
- GitHub Copilot CLI → `AGENTS.md`

## AGENTS.md rules

| Rule | Enforced by |
|---|---|
| `main`에 직접 커밋/push하지 않고 worktree에서 작업한다 | GitHub 브랜치 보호(필수 status check, 수동 설정) + lefthook pre-push |
| 커밋 전에 `make check`를 통과시킨다 | lefthook pre-commit + CI |
| 생성 파일(`frontend/src/lib/api/schema.d.ts`, sqlc/oapi-codegen 출력)은 직접 수정하지 않고 `api/openapi.yaml`/SQL을 고친 뒤 재생성한다 | CI에서 재생성 후 diff가 없는지 확인 |
| API 변경은 `api/openapi.yaml`을 먼저 고친다 (ADR-004) | advisory |
| DB 변경은 `backend/db/migrations/core/`의 SQL 마이그레이션으로 하고 ORM과 AutoMigrate는 쓰지 않는다 (ADR-003) | advisory |
| `core/`는 skeleton 전용이고 fork 전용 변경은 `app/`에 둔다 | advisory |
| Conventional Commits 형식을 쓴다 | lefthook commit-msg |
| 승인된 `docs/greenfield/` 문서와 `accepted` ADR은 직접 고치지 않고 `greenfield-change`/새 ADR로 바꾼다 | CI의 `scripts/check_artifacts.py` (기존 ADR 변경 감지는 advisory) |
| 비밀값(비밀번호, 토큰)을 커밋하지 않는다 | gitleaks (lefthook pre-commit + CI) |
| 명령은 scaffold의 `make setup`/`check`/`run`을 그대로 가리키고 다르게 쓰지 않는다 | advisory (문서 원칙) |

## Verification
- CI: GitHub Actions가 `make setup && make check`를 push와 pull request에서 실행하고, `scripts/check_artifacts.py docs/greenfield`와 생성 파일 diff 확인을 추가로 실행한다. 워크플로는 CI 종속을 줄이려고 `make`만 호출한다.
- Secret scanning: gitleaks (로컬 pre-commit과 CI), 보조로 GitHub 기본 secret scanning.
- Hooks: lefthook (`make setup`에서 설치). pre-commit은 `make check`와 gitleaks, commit-msg는 Conventional Commits 검사, pre-push는 `main` 직접 push 차단.
- 브랜치 보호: GitHub 설정에서 `main`에 필수 status check(CI)를 건다. 파일이 아닌 수동 설정이며 절차는 `AGENTS.md`에 적는다.
- `scripts/check_artifacts.py`는 `~/.agents/skills/using-greenfield/scripts/`의 복사본이며, 원본이 바뀌면 다시 복사한다.

## Project skills (to write later)
- `add-adr`: 새 ADR 작성과 기존 ADR을 `superseded`로 바꾸는 절차
- `add-api-endpoint`: `openapi.yaml` 수정 → 타입/서버 코드 재생성 → 핸들러/테스트 추가
- `add-migration`: `core/`와 `app/` 중 위치 선택, SQL 마이그레이션 작성, sqlc 재생성

## Changelog
- v1: initial harness.
