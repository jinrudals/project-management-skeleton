---
version: 1
status: accepted
---

# ADR-004 — API: REST(JSON) + OpenAPI

## Context
V-2, V-3, R-M1-6. Jenkins 스크립트가 curl로 결과를 업로드한다. fork에서 API가 늘어나도 Frontend와 계약이 맞아야 한다.

## Options
1. REST(JSON) + OpenAPI 명세 — curl 호출이 쉽고 업계 표준. Go와 SvelteKit의 타입을 명세에서 생성할 수 있음. 명세와 코드의 어긋남을 관리해야 함.
2. REST(JSON), 명세 없이 — 가장 단순함. Frontend 타입을 손으로 맞춰야 하고 불일치가 쉬움.
3. GraphQL 또는 gRPC — 타입이 강하고 조회가 유연함(GraphQL). Jenkins curl 호출이 불편하고 skeleton에 무거움.

## Decision
REST(JSON) + OpenAPI. 명세를 계약의 기준으로 두고 타입 생성 도구는 scaffold에서 고른다. Jenkins 같은 외부 호출자가 curl로 쓰기 어려워지면 재검토한다.
