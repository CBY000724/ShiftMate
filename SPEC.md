# ShiftMate 통합 구현 명세 v0.9.1
## 1. 제품 목표
사장님은 매장·인력·출결·제보·급여를 관리하고 직원은 앱으로 출퇴근/정정/제보 및 자기 급여 확인. 4인, 15작업일. 실제 결제, 송금, 세무/보험 신고, POS, 채용, 고객 리뷰 제외.

## 2. 구조
React OWNER web, Flutter STAFF app → HTTPS JSON /api/v1 → Java 21 LTS Spring Boot/Security/JPA (DEC-01, 팀 승인 PENDING) → MySQL. 비공개 사진 저장, 서버 scheduler. Docker/GitHub Actions; 배포 플랫폼 미정. api/openapi.yaml은 경로·스키마 원본, database/schema.sql은 DDL 원본. 자료형/필수값 검증은 서버 책임.
백엔드 개발 구조는 도메인 중심 패키지 및 Controller → Service → Repository 계층 분리를 적용하는 팀 공통 기준안으로 정의한다. 세부 규칙은 AGENTS.md 및 docs/development-conventions.md를 참조한다(DEC-13, 팀 승인 PENDING). 기존 DB/API 계약과 P1~P4 담당 범위는 변경하지 않는다.

## 3. 구현 순서
- P1: REQ-101~106 인증/권한, 매장, 초대, 근로조건·일정. 가장 먼저 공통 계약 및 2개 점주·직원 fixture.
- P2: REQ-201~206 출퇴근·승인·정정. P1의 활성 소속과 근무표, QR 필요.
- P3: REQ-301~304 제보/댓글/상태/경고. P1 소속 필요.
- P4: REQ-401~405 가정산·확정·지급·통계. P2 승인 출결 필요.
- 세부 수용 기준 docs/requirements.md / API·테이블·TC 매핑 docs/traceability.md.

## 4. 필수 업무 규칙
BR-01 FREE 1매장/활성 직원 5, PRO 5매장/20. BR-02 GPS 100m 이하 + QR. BR-03 중복 출근/미출근 퇴근 409. BR-04 정정 사유 및 승인만 급여 반영. BR-05 교육용 급여 정책. BR-06 확정/지급 후 원본 불변. BR-07 URGENT 2시간 미확인 1회 경고. BR-08 OWNER 자기 매장, STAFF 본인 정보.
상세 알고리즘, 정밀도, 잠금, week/month 경계는 docs/business-rules.md와 config/payroll-policy.json.

## 5. 상태
일정: SCHEDULED → WORKING → COMPLETED / ABSENT. attendances row는 일정 생성 시 SCHEDULED로 생성. review: PENDING → APPROVED/REJECTED, APPROVED는 확정 전 정정 요청·편집에 따라 PENDING 가능. 정정 PENDING → APPROVED/REJECTED; CORRECTION_REQUESTED는 응답의 displayStatus(저장 lifecycle 아님).
제보 RECEIVED → IN_REVIEW → RESOLVED. 급여 DRAFT → CONFIRMED → PAID. 급여 결제 외부 연동 없음.

## 6. 보안·품질
토큰은 기본 access 15분, refresh 7일 제안(검토 대상), 서버 refresh rotation, 로그아웃 폐기. OWNER 가입 시 FREE, STAFF 초대 수락 후 활성 소속. STAFF는 타 직원/타 매장 열람 금지; 매장 데이터 범위는 JWT에서 권한 확인 후 자원 소유권 재검증. 사진 공개 URL 금지. 페이지 0-based, size 기본 20 최대 100; 리스트 정렬 createdAt DESC, id DESC 기본.
씨드와 스크린샷은 가상 데이터만. 보안/법적 적합성 미검증.

## 7. 완료 조건
모든 MUST의 정상/예외 TC와 통합 IT-01~06 실행, 권한 위반 데이터 노출 0, 동시 등록/출근/정산 경쟁 검증, REQ-API-DB-SCR-TC 추적 유지, Swagger 계약 일치, CI build 성공. 테스트 결과서는 실제 실행 후 작성.
