---
version: 1
status: accepted
---

# ADR-003 — DB: PostgreSQL + sqlc + golang-migrate

## Context
V-5(DB 통합 가능성), V-6(마이그레이션만으로 시스템 고유 필드/테이블 추가), R-M1-5, R-M4-1. 시스템마다 DB가 갈라져 나중에 통합하기 어려웠다. 사용자는 ORM에 지쳤고 DB를 직접 다루는 경험을 쌓고 싶어 한다.

## Options
1. PostgreSQL + sqlc + golang-migrate — SQL 그대로 사용, 타입 안전한 Go 코드 생성, 마이그레이션이 순수 SQL이라 fork 확장이 쉬움. 쿼리와 생성 단계를 직접 관리해야 함.
2. PostgreSQL + GORM — CRUD가 빠르고 Django ORM과 비슷함. 자동 마이그레이션은 변경 이력이 약하고 쿼리가 숨겨져 추적이 어려움.
3. PostgreSQL + ent — 스키마를 코드로 선언하고 관계 탐색이 편함. 학습 비용이 크고 fork 확장 방식이 복잡함.

## Decision
PostgreSQL + sqlc + golang-migrate. 변경이 SQL 파일로 남아 fork 확장과 이후 DB 통합이 명시적이다. 마이그레이션 충돌과 fork 고유 쿼리 분리 방식은 scaffold에서 정한다.
