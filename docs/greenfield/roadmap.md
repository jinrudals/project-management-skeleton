---
version: 1
status: approved
inputs: [vision]
---

# Roadmap — project-management skeleton

## M1 — MVP: 등록 → 결과 업로드 → 계층별 결과 조회
Entry: vision approved. Exit: 새 환경에서 `docker compose` 한 번으로 기동하고, API로 프로젝트 계층·검증 단위·적용 대상·수행 묶음을 등록한 뒤 결과 업로드 API(curl)를 호출하면, 화면에서 프로젝트 계층별 결과가 조회된다.

- **R-M1-1** 프로젝트 CRUD (이름, 저장소 URL, Main 여부); refs: V-1
- **R-M1-2** 프로젝트 관계도 (상위/하위 계층, 순환 방지); refs: V-1
- **R-M1-3** 검증 단위 CRUD (닉네임, command, 수동 절차 필요 여부); refs: V-1
- **R-M1-4** 검증 적용 대상 (프로젝트 × 검증 단위); refs: V-1
- **R-M1-5** 검증 수행 묶음 (프로젝트별 번호)와 검증 결과 단위 저장; refs: V-1
- **R-M1-6** 결과 업로드 API (Jenkins가 호출); refs: V-3
- **R-M1-7** Backend/Frontend 분리 구조; refs: V-2
- **R-M1-8** 프로젝트 계층·수행 묶음·결과 조회 화면; refs: V-4
- **R-M1-9** 로컬에서 한 번에 기동 (예: docker compose); refs: V-6

## M2 — 순서도와 Admin
Entry: M1 exit met. Exit: A와 C가 모두 끝나야 B가 실행되는 순서도를 등록·조회할 수 있고 순환 등록은 거부되며, Admin 화면에서 공통 모델 데이터를 관리할 수 있다.

- **R-M2-1** 검증 단위 순서도 (AND 의존 DAG, 순환 불가); refs: V-1
- **R-M2-2** Admin 화면; refs: V-6

## M3 — 인증과 역할
Entry: M2 exit met. Exit: DB 계정으로 로그인하고 역할(관리자/일반 사용자/조회자 등)에 따라 접근이 제한된다. LDAP/OIDC를 추가할 수 있는 확장 지점이 있다.

- **R-M3-1** 로그인과 역할 (DB 계정 우선); refs: V-4
- **R-M3-2** LDAP/OIDC 확장 지점; refs: V-4

## M4 — fork 검증과 DB 통합 대비
Entry: M3 exit met. Exit: skeleton을 fork해 시스템 고유 필드/테이블을 마이그레이션만으로 추가하는 절차가 문서화되고, 실제로 fork하여 3일 이내에 vision의 성공 기준 항목이 모두 동작함을 확인한다.

- **R-M4-1** 시스템 고유 필드/테이블 마이그레이션 확장 절차; refs: V-5, V-6
- **R-M4-2** fork 후 3일 이내 성공 기준 검증; refs: V-6

## Excluded (post-MVP)
- 검증 단위 순서도 — M1의 결과 등록·조회 흐름에 필요 없어 M2로 미룸
- Admin 화면 — 흐름 검증에 필요 없어 M2로 미룸
- 인증/역할 — M1은 인증 없이 검증 가능해 M3로 미룸
- 마이그레이션 확장 검증 — 공통 모델이 안정된 뒤에 의미가 있어 M4로 미룸
- Jenkins plugin — vision의 non-goal(이번 범위 아님)
- 시스템 고유 비즈니스 로직 — vision의 non-goal(fork에서 구현)
- 여러 시스템 DB 자동 통합 도구 — vision의 non-goal

## Changelog
- v1: initial roadmap.
