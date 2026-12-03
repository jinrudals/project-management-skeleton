---
version: 1
status: accepted
---

# ADR-002 — Frontend: SvelteKit (SPA 모드)

## Context
V-2, V-4, R-M1-8. 결과 조회 화면은 링크로 공유할 수 있어야 한다. 사내 도구라 SEO는 필요 없다.

## Options
1. SvelteKit (SPA 모드, Go API 호출) — 선호, 코드가 적고 빠름. 생태계가 React보다 작고 Admin을 직접 만들어야 함.
2. React + Vite (SPA) — 사용 사례와 관리자 UI 라이브러리가 풍부함. 선호와 다르고 상용구가 많음.
3. Go 서버 렌더링(html/template + htmx) — 빌드가 단순함. frontend/backend 분리(V-2)와 맞지 않고 계층 트리 UI가 복잡해짐.

## Decision
SvelteKit SPA 모드. 클라이언트 라우터가 `/projects/12` 같은 URL을 제공하므로 북마크·링크 공유·뒤로 가기가 된다. 서버는 새로고침과 직접 접속 때 `index.html`로 되돌려야 하며(SPA fallback), API는 `/api/...`로 분리한다. Admin(R-M2-2)은 같은 앱의 보호된 경로로 둔다. SSR이 필요해지면 재검토한다.
