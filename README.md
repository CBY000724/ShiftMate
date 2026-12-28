# ShiftMate | SI 산출물 + AI 구현 계약
**설계 기준 v0.9.1 · 3주 · 4인 · 개발 착수용 / 승인 대기**

소상공인 근태·소통·급여 관리 웹(OWNER) 및 앱(STAFF). 이 저장소는 **구현 코드가 아닌 명세 패키지**다.

## 사용 순서
1. 팀 전체가 docs/decisions.md의 제안 정책을 검토하고 승인 여부 기록.
2. AGENTS.md → SPEC.md → 담당 docs/requirements.md → business-rules.md → schema.sql → openapi.yaml → screen-spec.md → test-cases.md 읽기.
3. D1~D3: ERD, API, 인증, 마이그레이션 합의. D4~D10: 기능별 구현. D9~D13: 통합·검증. D14~D15: 배포·회고.
4. AI/Codex 저장소 루트에서 작업. 한 번에 하나의 REQ 단위로 구현·검증. PR마다 REQ/TC 및 실제 실행 로그 기록.

## 계약 파일
- docs/ShiftMate_SI_Deliverables.pdf: v0.9 착수·분석·설계 문서 원본.
- SPEC.md: 구현 우선순위/상태 및 완성 조건.
- AGENTS.md: 작업 방식, 금지 사항, 패키지 구조.
- docs/development-conventions.md: 도메인별 패키지, 계층 책임, 명명·의존성 주입·테스트·PR 공통 개발 규칙(DEC-13 팀 승인 대기).
- api/openapi.yaml: JSON 표현의 YAML 1.2 호환 OpenAPI 3.0.3 계약. Swagger Editor/도구에서 열 수 있음.
- database/schema.sql: MySQL 8.0.16+ / 8.4 후보, 빈 개발용 DB 기준; 데이터 삭제 명령 없음.
- database/seed.sql: 가상 계정/업무 fixture. 로그인은 별도의 개발 bootstrap 필요(테스트용 비밀번호 환경변수 해싱).
- config/payroll-policy.json: 법적 요건을 확정하지 않는 시연용 계산 정책.
- docs/requirements.md, business-rules.md, screen-spec.md, architecture.md, decisions.md, traceability.md
- tests/test-cases.md, tests/acceptance-cases.json: 수동/자동 테스트 구현 기준, 실제 결과 아님.
- AI_PROMPT_LOG.md: AI 생성/역검증 기록 양식.
- VALIDATION.md: 패키지 자체 검증 범위.

## 기술
Java 21 LTS (DEC-01, 팀 승인 PENDING) / Spring Boot 3.5 계열 제안 / Spring Security / JPA / MySQL / React / Flutter / Swagger / Docker / GitHub Actions. 정확한 patch·Node/Flutter 버전·배포 AWS/Render는 팀 합의 후 lockfile 기록.

## AI에게 보내는 첫 요청
> AGENTS.md와 SPEC.md를 읽고 담당 파트의 요구사항·OpenAPI·SQL·TC를 대조하라. 먼저 구현 계획과 계약 충돌을 보고하라. 승인된 범위 내에서 REQ 단위로 작업하라. 기존 파일을 읽은 뒤 변경하고 테스트를 실행하라. 실패 또는 미실행을 숨기지 말고 AI_PROMPT_LOG.md에 기록하라. 명세 변경이 필요하면 CR을 제안하고 승인 전 임의 변경하지 마라.

주의: PDF v0.9 대비 상세화된 기술적 결정은 docs/decisions.md가 우선. 지급은 실제 송금이 아닌 상태 기록, 급여는 교육용 정책이다. 실제 근로자 정보/실제 QR/계정 자격증명 사용 금지.
