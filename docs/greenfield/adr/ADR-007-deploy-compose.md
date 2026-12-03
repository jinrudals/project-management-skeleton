---
version: 1
status: accepted
---

# ADR-007 — 배포/기동: docker compose 기본, 로컬 스크립트 병행, 이미지는 12-factor

## Context
V-6, R-M1-9. 새 환경에서 명령 한 번으로 기동해야 한다. 사용자는 로컬 스크립트, docker compose, Kubernetes 세 가지가 모두 필요하다고 보았다. 승인된 로드맵에는 docker compose까지만 있다.

## Options
1. docker compose — 한 번에 기동하고 환경이 달라도 동일하게 동작함. Docker가 막힌 환경에서는 쓸 수 없음.
2. 로컬 프로세스(Makefile/스크립트) — Docker 없이 되고 디버깅이 쉬움. Go, Node, PostgreSQL 설치가 필요해 "한 번에 기동"이 어려움.
3. Kubernetes(Helm/Kustomize) — 운영에 바로 쓸 수 있음. M1에는 과하고 로드맵에 없음.

## Decision
docker compose를 기본 기동 방식으로, Makefile 기반 로컬 기동을 개발용으로 병행한다. Kubernetes는 매니페스트를 이 skeleton에 포함하지 않고, 이미지를 12-factor 방식(환경변수 설정, 무상태)으로 만들어 fork가 매니페스트를 작성할 수 있게만 보장한다. 매니페스트를 skeleton에 포함해야 하면 `greenfield-change`로 로드맵에 마일스톤을 추가한다.
