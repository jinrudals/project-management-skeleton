---
version: 1
status: approved
---

# Vision — project-management skeleton

## Problem
여러 회사에서 거의 같은 시스템(예: Design Verification Regression System, Design Quality Check System)을 매번 Model부터 맨바닥에서 다시 만들었다. 시스템마다 DB를 따로 가져가 나중에 통합하기 어려웠다. framework보다는 가벼운 skeleton이 필요하다.

## Items
- **V-1** 공통 도메인 모델을 제공한다: 프로젝트(이름, 저장소 URL, Main 여부), 프로젝트 관계도(상위/하위, Top–HPDF–IP 계층), 검증 단위(닉네임, command, 수동 절차 필요 여부), 검증 단위 순서도(여러 선행 단위가 모두 끝나야 실행되는 AND 의존 DAG, 순환 불가), 검증 적용 대상, 검증 수행 묶음(번호), 검증 결과 단위.
- **V-2** frontend와 backend가 분리된 web-application skeleton이다. 시스템 하나를 완성하는 것이 아니라, 실제 시스템은 이 skeleton을 fork해서 만든다.
- **V-3** Jenkins가 호출하는 결과 업로드 API를 제공한다. Jenkins 실행 자체는 이 앱의 일이 아니다.
- **V-4** 사용자는 나 자신(여러 회사에서 재사용하는 개발자), SoC 설계/검증 엔지니어(웹사이트 최종 사용자), 프로젝트 관리자/리더(결과 조회)이다.
- **V-5** 초기에는 단독 DB로 쓸 수 있고, 상황에 따라 여러 시스템이 DB를 통합할 수 있도록 공통 모델을 설계한다.
- **V-6** 성공 기준: skeleton을 fork한 뒤 3일 이내(skeleton에 익숙한 본인이 혼자 작업 기준)에 다음이 모두 동작한다: 공통 모델 CRUD API(프로젝트/관계도/검증 단위/순서도), 결과 업로드 API, 프로젝트 계층·수행 묶음·결과 조회 화면, Admin 화면, 로컬에서 한 번에 기동(예: docker compose), 시스템 고유 필드/테이블 추가를 마이그레이션만으로 완료.

## Constraints
- 선호(미확정, architecture 단계에서 비교·확정): Backend Go, Frontend SvelteKit, DB PostgreSQL.
- 확정된 일정, 예산, 배포 환경 제약은 말씀하신 것이 없다.

## Non-goals
- Jenkins 실행/파이프라인 자체 (앱은 정의·결과만 다룸).
- Jenkins plugin (있으면 좋지만 이번 범위 아님).
- Regression/Quality Check 등 시스템 고유 비즈니스 로직 (fork에서 구현).
- 범용 framework/plugin 시스템 (skeleton일 뿐; module 형태는 바람직하나 어렵다고 판단).
- 여러 시스템 DB 자동 통합 도구.

## Changelog
- v1: initial vision.
