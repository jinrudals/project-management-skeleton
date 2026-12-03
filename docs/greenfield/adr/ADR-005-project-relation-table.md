---
version: 1
status: accepted
---

# ADR-005 — 프로젝트 관계도: 관계 테이블(N:M)

## Context
V-1, R-M1-2, R-M2-1. 하나의 프로젝트(IP 등)가 여러 최상위 프로젝트에서 사용될 수 있어 상위가 여럿일 수 있다(사용자 확인). 검증 단위 순서도도 여러 선행을 가진 DAG다.

## Options
1. 관계 테이블 `project_relation(parent_id, child_id)` — 말씀하신 모델 그대로이며 N:M 지원, 순서도와 같은 방식. 계층 조회에 재귀 쿼리(WITH RECURSIVE)가 필요하고 순환은 애플리케이션에서 막아야 함.
2. `project.parent_id` 컬럼 — 가장 단순함. 상위가 하나뿐인 트리만 가능해 N:M을 표현할 수 없음.
3. Closure table — 계층 조회가 빠름. 쓰기가 복잡하고 skeleton에 과함.

## Decision
관계 테이블. N:M이 필요하고, 데이터 규모가 작아 재귀 쿼리로 충분하다. 순환 방지는 등록 시 검증한다. 조회 성능이 문제가 되면 closure table을 검토한다.
