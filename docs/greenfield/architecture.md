---
version: 1
status: approved
inputs: [vision, roadmap]
---

# Architecture — project-management skeleton

Decisions are recorded as ADRs in `adr/`. Sized for M1; later milestones are
checked against it below.

## Context

```mermaid
C4Context
  Person(user, "SoC 설계/검증 엔지니어", "프로젝트, 검증 단위를 등록하고 결과를 조회")
  Person(lead, "프로젝트 관리자/리더", "계층별 결과 조회")
  System(system, "project-management skeleton", "공통 모델(프로젝트, 계층, 검증 단위, 수행 묶음, 결과) 관리와 결과 조회")
  System_Ext(jenkins, "Jenkins", "검증 실행(범위 밖). 결과를 업로드 API로 전송")
  Rel(user, system, "등록/조회")
  Rel(lead, system, "결과 조회")
  Rel(jenkins, system, "결과 업로드 (REST)")
```

## Containers

```mermaid
C4Container
  Person(user, "사용자")
  System_Ext(jenkins, "Jenkins")
  Container_Boundary(app, "project-management skeleton (docker compose)") {
    Container(web, "Frontend", "SvelteKit SPA", "계층·수행 묶음·결과 조회 화면 (/projects/...)")
    Container(api, "Backend", "Go + Gin, OpenAPI", "공통 모델 CRUD와 결과 업로드 (/api/...)")
    ContainerDb(db, "Database", "PostgreSQL", "sqlc 쿼리, golang-migrate SQL 마이그레이션")
  }
  Rel(user, web, "사용", "HTTPS")
  Rel(web, api, "호출", "REST/JSON")
  Rel(jenkins, api, "결과 업로드", "REST/JSON")
  Rel(api, db, "읽기/쓰기", "SQL")
```

## Decisions
- ADR-001 — Backend: Go + Gin.
- ADR-002 — Frontend: SvelteKit (SPA 모드).
- ADR-003 — DB: PostgreSQL + sqlc + golang-migrate.
- ADR-004 — API: REST(JSON) + OpenAPI.
- ADR-005 — 프로젝트 관계도: 관계 테이블(N:M).
- ADR-006 — 저장소: Monorepo.
- ADR-007 — 배포/기동: docker compose 기본, 로컬 스크립트 병행, 이미지는 12-factor.

## Later milestones check
- M2 (순서도, Admin): 순서도도 관계 테이블과 재귀 쿼리로 저장해 ADR-005와 일관되며 깨지는 것은 없다. Admin은 Django처럼 자동 제공되지 않아 SvelteKit에서 직접 만들어야 하므로 일정 위험이다.
- M3 (인증/역할): Gin 미들웨어로 붙이면 구조는 유지된다. 세션/JWT와 LDAP/OIDC 라이브러리 선택은 새 ADR이 필요하다. 깨지는 것은 없다.
- M4 (fork 확장): fork가 자기 마이그레이션을 추가할 때 skeleton 업데이트와 번호가 충돌할 수 있고, sqlc 생성 코드에 fork 고유 쿼리를 섞으면 병합이 어렵다. skeleton과 fork의 마이그레이션·쿼리 디렉터리를 분리하는 방식이 필요하며 scaffold에서 정한다.

## Changelog
- v1: initial architecture.
