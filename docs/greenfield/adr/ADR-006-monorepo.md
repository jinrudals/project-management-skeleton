---
version: 1
status: accepted
---

# ADR-006 — 저장소: Monorepo

## Context
V-2, R-M1-7, R-M1-9. skeleton은 fork 한 번으로 전체를 가져가야 한다. frontend/backend 분리는 코드와 실행 단위의 분리이지 저장소 분리가 아니다.

## Options
1. Monorepo(`backend/`, `frontend/`, 배포 파일을 한 저장소에) — fork가 한 번이고 API와 UI 변경을 한 커밋으로 맞춤. 두 언어 도구가 섞임.
2. 두 저장소 — 팀·권한 분리가 쉬움. fork가 두 번이고 버전을 맞추기 어려움.
3. 한 저장소 + SvelteKit 빌드를 Go 바이너리에 임베드 — 배포가 가장 단순함. 개발 중 분리가 흐려지고 빌드가 복잡해짐.

## Decision
Monorepo. 세부 디렉터리 레이아웃은 scaffold 단계에서 정한다. 팀이나 권한을 나눠야 하는 요구가 생기면 재검토한다.
