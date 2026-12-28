# ShiftMate | SI 산출물 + AI 구현 계약
**설계 기준 v0.9.1 · 3주 · 4인 · 개발 착수용 / 승인 대기**

소상공인 근태·소통·급여 관리 웹(OWNER) 및 앱(STAFF). 이 저장소는 SI 명세와 초기 백엔드·React 프론트엔드 개발 골격을 포함한다. 실제 업무 기능은 아직 구현하지 않았다.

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

## 로컬 개발 환경 준비

현재는 환경 설정 템플릿과 백엔드·React 프론트엔드 기본 프로젝트를 제공한다. Flutter 앱 실행 코드, Docker 설정 및 업무별 환경변수 바인딩은 후속 단계에서 구현하고 검증한다. 포트·DB명·애플리케이션 환경변수 이름은 로컬 개발용 기준안이며 팀 리뷰 후 확정한다. 백엔드 버전·패키지 및 빌드·테스트 방법은 [backend/README.md](backend/README.md), React 초기 프로젝트와 실행 방법은 [frontend/README.md](frontend/README.md)를 참조한다.

1. `develop` 브랜치에서 작업한다. 기능별 개발은 `feature/REQ-xxx-*` 브랜치를 사용한다.
2. 저장소 루트의 `.env.example`을 각자 `.env`로 복사한다(Git Bash: `cp .env.example .env`, PowerShell: `Copy-Item .env.example .env`). 개인 환경변수 파일은 Git에 커밋하지 않는다.
3. 전용 로컬 MySQL 데이터베이스(예: `shiftmate`)와 계정을 준비하고, 데이터베이스 연결 정보 및 본인의 비밀번호를 지정한다. 운영 DB 또는 기존 데이터가 있는 DB에 `schema.sql`이나 `seed.sql`을 실행하지 않는다.
4. JWT 시크릿은 인증 구현에서 선택한 서명 알고리즘의 요구사항을 충족하는 암호학적으로 안전한 무작위 값으로 로컬에서 생성한다. 비밀번호·JWT 시크릿은 기본값으로 제공하지 않으며 실행 코드에서는 필수 시크릿 누락 시 시작을 거부하도록 구현한다.
5. Spring Boot는 루트 `.env` 파일을 자동으로 읽지 않는다. 실제 실행 시 IDE Run Configuration 또는 실행 셸/배포 환경의 **환경변수**로 서버 설정을 전달한다. 이후 Docker 구성 시 명시적으로 필요한 변수만 전달한다. `.env.example`은 복사 양식일 뿐 실행 설정이 아니다.
6. React에는 공개 API 주소만 별도로 설정한다(Vite 초기 설정: `frontend/.env.local`에 `VITE_API_BASE_URL=http://localhost:8080/api/v1`). Flutter도 실행 대상에서 접근 가능한 공개 API 주소만 개발 실행 설정으로 전달한다. 실제 기기와 에뮬레이터의 localhost는 개발 PC가 아닐 수 있으므로 환경에 맞는 주소를 사용한다. 서버 시크릿을 프론트엔드나 Flutter 코드·빌드에 포함하지 않는다.

| 환경변수 | 용도 | 예시/설정 방식 |
| --- | --- | --- |
| `SERVER_PORT` | 백엔드 HTTP 포트 | 8080 (OpenAPI 예시와 일치) |
| `SPRING_DATASOURCE_URL` | 로컬 MySQL JDBC 연결 | `jdbc:mysql://localhost:3306/shiftmate` |
| `SPRING_DATASOURCE_USERNAME` | 개발용 DB 계정 | `shiftmate_dev` (계정은 직접 생성) |
| `SPRING_DATASOURCE_PASSWORD` | DB 비밀번호 | 각자 설정, 템플릿은 공란 |
| `JWT_SECRET` | JWT 서명 시크릿 (바인딩 예정) | 무작위 비밀값, 템플릿은 공란 |
| `SHIFTMATE_DEMO_PASSWORD` | 개발 전용 fixture BCrypt bootstrap | 각자 설정, 운영에서 사용 금지 |
| `SHIFTMATE_UPLOAD_DIR` | 비공개 첨부 파일 경로 (바인딩 예정) | `./storage/private` (서버 실행 디렉터리 기준) |
| `SHIFTMATE_CORS_ALLOWED_ORIGINS` | 허용 웹 origin (바인딩 예정) | `http://localhost:5173` (로컬 Vite 사용 시 예시) |
| `VITE_API_BASE_URL` | React의 공개 API 주소 (Vite 채택 시) | `http://localhost:8080/api/v1` |

### Git에 포함하거나 제외할 파일

- 포함: `.env.example`, Gradle/Maven wrapper 및 의존성 lockfile, 코드, SQL schema/seed, OpenAPI와 SI 산출물.
- 제외: 실제 `.env`와 로컬 환경변수 파일, IDE 개인 설정, 빌드 결과, `node_modules`, Flutter 캐시, 개인 키/서명 파일, 로그 및 비공개 첨부파일.
- `.gitignore`는 이미 Git에 등록된 파일을 자동으로 추적 해제하지 않는다. `git status --short`와 `git ls-files`를 먼저 확인한 후 필요한 경우 팀 리뷰를 거쳐 해당 파일만 인덱스에서 제거한다. 로컬 파일을 삭제하지 않는다.
- 민감정보는 Git에 올리기 전에 직접 확인한다. `.gitignore`는 보안 검증의 대체 수단이 아니다.

## AI 개발 통제 (DEC-14, 팀 승인 PENDING)
- 루트 [AGENTS.md](AGENTS.md)가 전체 작업 규칙과 AI 권한 등급을 정의한다. 하위 경로별 지침: [Backend](backend/AGENTS.md), [Frontend](frontend/AGENTS.md), [API](api/AGENTS.md), [DB](database/AGENTS.md), [Tests](tests/AGENTS.md).
- 담당 범위 내 구현·검증(L1)은 자율 수행, 공용 계약·환경·다른 파트·Git 기록 변경(L2)은 사전 승인, 보안/테스트/이력 우회(L3)는 자율 수행 금지. 팀 정책 승인과 개인 작업 요청을 구분한다.
- mobile은 초기화 시 전용 지침 추가. 기존 프로젝트에 없는 도메인 폴더는 미리 생성하지 않는다.
- AGENTS는 지시 체계이며 기술적 강제 장치가 아니다. CODEOWNERS, 브랜치 보호, CI는 관리자/팀 합의 후 개별 설정한다.

## AI에게 보내는 첫 요청
> AGENTS.md와 SPEC.md를 읽고 담당 파트의 요구사항·OpenAPI·SQL·TC를 대조하라. 먼저 구현 계획과 계약 충돌을 보고하라. 승인된 범위 내에서 REQ 단위로 작업하라. 기존 파일을 읽은 뒤 변경하고 테스트를 실행하라. 실패 또는 미실행을 숨기지 말고 AI_PROMPT_LOG.md에 기록하라. 명세 변경이 필요하면 CR을 제안하고 승인 전 임의 변경하지 마라.

주의: PDF v0.9 대비 상세화된 기술적 결정은 docs/decisions.md가 우선. 지급은 실제 송금이 아닌 상태 기록, 급여는 교육용 정책이다. 실제 근로자 정보/실제 QR/계정 자격증명 사용 금지.
