# ShiftMate — AI 개발 에이전트 운영 규칙 (v1.0 기준안)

적용 대상: 저장소 전체. 기존 SPEC v0.9.1, DEC-01~13, P1~P4 담당 범위 및 DB/API 계약을 유지한다. AI 작업 통제의 신규 팀 운영 기준안은 DEC-14(PENDING)이며 팀 승인으로 확정한다. 이 문서는 설계 승인·테스트 통과·배포를 대신하지 않는다.

## 1. 목적 및 정본
- 제품: OWNER React 웹 / STAFF Flutter 앱 / Java 21 Spring Boot·Security·JPA / MySQL. 실제 결제·송금·세무/보험 신고 및 법적 급여 보증은 범위 밖이다.
- 작업 시작 전 SPEC.md, docs/decisions.md, docs/requirements.md의 담당 REQ, docs/business-rules.md, 관련 TC를 읽는다. 필요에 따라 docs/traceability.md, docs/screen-spec.md, docs/development-conventions.md, api/openapi.yaml, database/schema.sql, config/payroll-policy.json을 대조한다.
- 승인된 DEC/CR > SPEC 및 business-rules > schema.sql(DB 계약), OpenAPI(API 계약) > 화면·TC > PDF v0.9. 이 순서는 임의로 계약을 덮어쓰는 허가가 아니다. 문서나 코드가 충돌하면 영향을 설명하고 해당 변경을 중단한다.
- 하위 AGENTS.md는 해당 경로의 상세 규칙이다. 공통 보안·승인·검증 기준을 완화하거나 기존 업무 계약을 변경할 수 없다. 모순 시 작업 중단 및 보고.
- PENDING은 승인된 정책이 아니다. 안전한 독립 작업·프로토타입은 가능하나 미승인 결정에 의존하는 기능을 확정하거나 병합하지 않는다. 승인자·일시·근거·영향 범위를 docs/decisions.md 또는 CR에 기록한다.

## 2. 권한 등급
| 등급 | 처리 방식 | 대상 |
| --- | --- | --- |
| L1 | 현재 요청 범위에서 자율 실행 | 담당 기능 코드/DTO/검증/테스트 수정, 관련 버그 수정, 비파괴적 조회·로컬 빌드/테스트, 계약 이내 리팩터링, 작업 로그 기록 |
| L2 | 변경 전 관련 담당자/사용자 승인 | DB 스키마·API·업무 정책·상태 전이·공통 모듈·의존성·환경/배포 설정·다른 담당 영역 변경, 신규 기능, 공용 문서 계약 변경, Git 브랜치 생성/전환·커밋·푸시·PR 생성/병합 |
| L3 | AI 자율 수행 금지 | main 직접 작업/직접 푸시, 보호 규칙 우회, 강제 푸시/이력 재작성, 데이터 삭제/운영 DB 조작, 보안·테스트 약화, 비밀정보 노출, 미수행 검증 성공 보고, 승인 기록 조작 |

- 사용자 요청에 명시된 L2 작업은 현재 세션 작업 허가로 볼 수 있으나 팀 승인/관련 담당자 리뷰까지 자동 대체하지 않는다. 허가는 해당 변경 범위에만 적용한다.
- L1도 지정된 REQ/파트/파일 범위를 넘어가지 않는다. 범위가 불명확하면 먼저 질문한다. 단순 조회, 설명, 안전한 검증까지 불필요하게 승인 요청하지 않는다.
- 다른 사람의 미커밋 변경을 보존한다. 예상하지 못한 변경이 관련 파일에 있으면 작업을 멈추고 확인한다. 기본 명령으로 강제 초기화·삭제·덮어쓰기를 하지 않는다.

## 3. 작업 절차
1. 확인: 현재 브랜치·git status, 담당 REQ/BR/API/TC, 기존 코드와 관련 문서를 확인한다. 비밀값을 출력하거나 읽어 로그에 복사하지 않는다.
2. 계획: 목적, 담당 파트, 허용 수정 경로, 변경 예상 파일, 계약/타 파트 영향, 검증 계획을 간단히 보고한다. L2이거나 충돌이 있으면 승인 대기. 승인 범위의 L1은 계획 보고 후 진행할 수 있다.
3. 구현: 기존 구조에 맞춰 최소 변경. 불필요한 재작성, 새 라이브러리·파일·요구사항 추가 금지. 사용자가 작성한 코드와 기존 기능을 보존한다.
4. 검증: 변경 목록·diff 검토, 해당 REQ의 정상/예외 및 회귀 테스트, 필요한 경계값/동시성/권한 확인. 실행 실패는 원인과 결과를 기록한다.
5. 보고: REQ/API/TC, 변경 파일, 변경 이유, 실제 검증 명령·결과, 미실행/결함, 다음 단계. AI_PROMPT_LOG.md에 사실 기반 작업 기록을 남기고 리뷰 전 완료 처리하지 않는다. 읽기 전용 작업은 코드를 수정하지 않는다.

## 4. 파트 및 파일 책임
| 파트 | 담당 REQ | 도메인 |
| --- | --- | --- |
| P1 | REQ-101~106 | auth, store, schedule |
| P2 | REQ-201~206 | attendance |
| P3 | REQ-301~304 | feedback |
| P4 | REQ-401~405 | payroll, statistics |

- 이 표는 기능 범위이며 실제 팀원 이름·권한은 팀에서 확정한다. 각 기능에 대응하는 웹/앱 화면, 테스트와 DTO도 대응 REQ 범위 내에서 작업한다.
- common, 보안 설정, DB·API 정본, 공용 빌드/설정은 공유 계약. 변경 시 영향 파트와 공동 리뷰. 다른 도메인의 Controller/Repository를 직접 호출하지 않고 공개 Service 계약을 이용한다.
- 기능 폴더 미생성 시 빈 구조를 무더기로 먼저 만들지 않는다. Flutter 초기화 시 mobile/lib/{api,auth,features}와 전용 AGENTS.md를 승인된 범위에서 작성한다.

## 5. 필수 기술 계약 (기존 유지)
- API prefix /api/v1, 성공 {success:true,data:...}, 실패 {success:false,errorCode,message}; 204는 body 없음. OpenAPI camelCase와 DB snake_case 매핑, 필수값·형식은 서버 검증.
- actorId는 JWT sub에서 얻는다. 요청 ownerId/userId를 신뢰하지 않는다. 메서드/서비스 인가와 소유권 필터링 모두 적용; OWNER 자기 매장/STAFF 본인 정보.
- 근태·정정·확정은 트랜잭션. 동일 직원 변경은 store_members 먼저 잠금, payroll 월순 → attendance ID순 → correction ID순. 예외 시 롤백. 상세 범위·정렬·한도 잠금은 business-rules 및 DEC-06.
- 비밀번호 BCrypt, refresh/QR/invite 원문 미저장, 환경변수로 시크릿 주입. 개인정보·토큰·실제 QR·비밀번호 로그 금지. 실제 .env, 개인 키·비공개 첨부·빌드 산출물 커밋 금지.
- 시간 UTC DATETIME(6) 저장, ISO 8601 offset API, KST 업무일; 금액 BigDecimal/DECIMAL(14,2) 및 정의된 rounding, 프론트 급여 계산 금지(표시는 가능).
- Bean Validation, @RestControllerAdvice 및 인증 필터의 공통 오류, 생성자 주입, DTO/Entity 분리, JPA N+1 점검. 실제 DB/보안/법적 검증 없이 적합성 주장 금지.

## 6. 구조·개발 컨벤션 (DEC-13 PENDING)
- Java 21 LTS 및 현재 Gradle wrapper/build.gradle 기준. 백엔드는 기존 base package 내 도메인별 common/auth/store/schedule/attendance/feedback/payroll/statistics. 필요한 도메인만 생성.
- 도메인 내부 controller/service/repository/entity/dto. 전체 기능을 최상위 계층별로만 분류하지 않는다. Controller → Service → Repository. Entity 직접 반환 금지, Controller DB 직접 호출·업무 로직 금지.
- private final 생성자 주입, 필드 @Autowired 금지. Lombok 승인 전 명시적 생성자; 승인 시 @RequiredArgsConstructor 기본. 순환 참조·우회 설정 금지.
- 자세한 명명·의존 방향·테스트·PR 기준은 docs/development-conventions.md. frontend/src/{api,auth,pages,components}; 모바일은 위 기준 참고.

## 7. 변경 통제 및 중단 조건
- CR 필요: 계약/범위/정책/스키마/공통 설정의 변경 요청. 서식: CR-ID | 요청·이유 | 변경 전후 | 영향 REQ/BR/API/DB/SCR/TC·파트 | 대안 | 승인자/일시/상태 | 검증 계획. 승인 전 기존 정본과 구현 유지.
- 계획과 실제 코드/명세 불일치, 필요한 승인이 없음, 소유권 경계 침범, 시크릿 노출 위험, 기존 테스트 실패 또는 환경 차단, 운영/실데이터 쓰기 위험이 발견되면 영향받는 작업을 중단하고 보고한다. 안전한 독립 검증은 계속할 수 있다.
- 오류 우회 목적의 검증 제거, 제약조건 해제, 보안 비활성화, 예외 삼키기, 테스트 강제 성공/스킵 금지. 실패는 숨기지 않는다.
- 규칙 파일·승인 기준 자체 변경은 L2. 사용자 승인 범위에서만 초안 갱신 가능하며, AI가 자체 권한을 확대할 수 없다.

## 8. Git 및 리뷰
- main = 릴리스, develop = 통합, feature/REQ-xxx-* = 기능 작업. 공통 초기화/문서 작업 브랜치는 팀에서 정한다.
- 현재 브랜치 확인. main 직접 작업 금지; 업무 기능은 지정 feature 브랜치에서 작업. develop의 직접 변경은 팀 합의된 공통 작업 또는 별도 승인에 한함.
- 승인 없이 브랜치 전환·커밋·푸시·PR·병합 금지. 작업 후 커밋 메시지 및 PR 초안 제안은 가능.
- PR: REQ/API/TC, 파일, 계약 변경 여부, DEC/CR, 실제 검증, 미검증/결함, 리뷰어. API/DB/공유 변경은 영향 담당자 검토 필수.
- CODEOWNERS·브랜치 보호·CI는 팀/관리자가 별도로 설정하고 확인한다. 이 파일 자체로 기술적 강제가 보장되지는 않는다.

## 9. 완료 및 증거
- 코드/명세/TC 정합성, 정상·예외·회귀 수용 기준, 실제 로그 및 사람이 검토한 결과. 업무 TC를 실행하지 않은 빌드 성공은 기능 합격이 아니다.
- 결과는 PASS / FAIL / NOT_RUN으로 분리. 사유·실제값·명령·환경·가능한 로그 경로를 명시한다. 실패/미검증은 완료로 표시하지 않는다.
- 문서 작업만 수행한 경우 문서 링크·변경 범위·diff 검증을 기록하고 앱 테스트는 NOT_RUN(해당 없음 또는 미실행)으로 표기한다.
- AI_PROMPT_LOG.md: 작업 ID, 날짜, 도구, SPEC/REQ·관련 DEC/CR, 요청/응답, 수정 파일, 사람 확인 및 재수정, 명령/실제 결과, 리뷰 상태. 실제로 확인하지 않은 승인·수정·배포 결과를 적지 않는다.
