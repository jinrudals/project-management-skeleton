---
version: 1
status: accepted
---

# ADR-001 — Backend: Go + Gin

## Context
V-2(frontend/backend 분리), V-6(fork 후 3일 이내), R-M1-7. 기존에는 Django만 사용했다. Go는 선호였고 확정 제약은 아니었다. 이 skeleton이 범용 framework가 아니어야 한다는 비전의 non-goal은 웹 framework 사용을 막지 않는다.

## Options
1. Go + 경량 라우터(chi 등) — 단일 바이너리, 의존성 적음. CRUD 보일러플레이트가 많음.
2. Go + Gin — 바인딩·미들웨어 편의, 사용 사례 많음. Admin/인증/마이그레이션은 별도 구성.
3. Python + Django — Admin, 인증, 마이그레이션이 기본 제공되고 익숙함. 런타임이 무겁고 업계 사용 사례가 적다고 느낀다는 이유로 사용자가 배제.

## Decision
Go + Gin. 사용자가 Go를 선호하고, 사용 사례가 많은 프레임워크를 원했다. Django가 제공하던 Admin(R-M2-2), 인증(R-M3-1), 마이그레이션(R-M4-1)은 직접 구성해야 하며 해당 마일스톤에서 일정 위험으로 다룬다. Gin이 skeleton의 확장 방식(미들웨어, 라우팅)에 맞지 않으면 재검토한다.
