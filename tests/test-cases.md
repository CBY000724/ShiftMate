# 테스트 계획 및 수용 기준

각 TC는 새 트랜잭션 또는 isolated fixture. Spring Boot 통합 테스트는 Testcontainers/MySQL 또는 전용 테스트 DB를 사용하고 고정 Clock 주입. 실패 시 상태 및 row count 확인. 현재 모두 NOT_RUN. 명세만 작성되었으며 구현/실행은 별도.

| TC | REQ | 사전조건 | 실행 | 기대 결과 |
| --- | --- | --- | --- | --- |
| TC-101 | REQ-101 | 새 OWNER email, 유효 비밀번호 환경변수 | POST /auth/signup → /auth/login → 틀린 비밀번호 로그인 | 201 FREE OWNER; 200 tokens; 401 AUTH_001; hash does not equal input |
| TC-102 | REQ-102 | owner A JWT; store 2 is owned by B | GET /stores/2/attendances?dateFrom=2027-01-01&dateTo=2027-01-31 | 403 AUTH_003; no row changes |
| TC-103 | REQ-103 | owner A FREE already has store 1; fill store 1 with 5 active staff | POST /stores then POST /invitations/accept with valid 6th staff | 403 AUTH_003 both; active counts remain 1 and 5 |
| TC-104 | REQ-104 | store 1 eligible schedule; old QR token | POST /stores/1/qr; POST /schedules/{id}/check-in with previous raw token at exact coordinates | 200 new QR; 403 ATT_003; no attendance change |
| TC-105 | REQ-105 | expired invite code and used invite code | POST /invitations/accept for each | 400 VAL_001 expired; 409 INV_001 used; counts unchanged |
| TC-106 | REQ-106 | member 1 schedule exists at 09:00–15:00 KST | POST /stores/1/schedules overlap 10:00–16:00 KST | 409 CONFLICT_001; no work_schedules or attendance inserted |
| TC-107 | REQ-103 | FREE store active members 4; two different valid invites/staff | parallel acceptInvite requests; DB separate connections | one 201 one 403; count 5; losing invite remains unused |
| TC-201 | REQ-201 | staff A JWT; schedules for members 1,2,3 | GET /me/schedules date range Jan 2027 | 200 only member1 records |
| TC-202 | REQ-202 | STAFF schedule SCHEDULED and active; QR valid | check-in at computed Haversine distance >100m; then exact store coordinate with store2 QR | 403 ATT_002 and ATT_003; lifecycle SCHEDULED |
| TC-203 | REQ-203 | one WORKING schedule and one SCHEDULED | check-in WORKING; check-out SCHEDULED with valid location/QR | 409 ATT_004 and ATT_005; check times unchanged |
| TC-204 | REQ-204 | attendance 2 COMPLETED/PENDING; owner A JWT | PATCH /attendances/2/review decision APPROVE | 200 APPROVED, reviewed_by=1, reviewed_at set |
| TC-205 | REQ-205 | attendance 2 editable; staff A JWT | POST correction reason blank → valid reason and proposedOut; OWNER PATCH decision APPROVE | 400 VAL_001; 201 PENDING; 200 APPROVED; attendance proposedOut and audit saved; review PENDING |
| TC-206 | REQ-206 | member 1 confirmed Jan payroll locks attendance 1 | PATCH review, POST correction and PATCH existing correction decision | 409 PAY_001; payroll item and attendance snapshot unchanged |
| TC-207 | REQ-203 | schedule SCHEDULED; current valid QR/coordinate | send two parallel POST check-in requests | one 200 one 409 ATT_004; one check-in timestamp |
| TC-301 | REQ-301 | staff active store 1 | POST multipart feedback missing category, then missing body | 400 VAL_001, no feedback or orphan file |
| TC-302 | REQ-302 | owner B; feedback1 belongs store1 | GET /feedbacks/1; POST comments | 403 AUTH_003 both; no comment |
| TC-303 | REQ-303 | feedback1 RECEIVED | PATCH /feedbacks/1/status RESOLVED | 409 CONFLICT_001; still RECEIVED |
| TC-304 | REQ-304 | URGENT RECEIVED; clock advance exactly 2 hours | execute scheduled alert job once | unconfirmed_alert=true, exactly 1 notification to store owner |
| TC-305 | REQ-304 | TC-304 result and another IN_REVIEW urgent feedback | execute scheduled alert twice; then OWNER acknowledge | no duplicate; acknowledged false flag, IN_REVIEW item no notification |
| TC-401 | REQ-401 | fixture attendance1 APPROVED, attendance2 PENDING | staff A GET /me/payroll-estimate?month=2027-01 | estimated=true; gross=84000, excludedCount=1, no DRAFT required |
| TC-402 | REQ-402 | same fixture plus owner A | POST /stores/1/payrolls/draft {"month":"2027-01"} | 200; member1 DRAFT items only attendance1, attendance2 excluded |
| TC-403 | REQ-403 | attendance1 18–24 KST, 12000/hr DEMO_NIGHT; no eligible weekly | calculate and draft Jan | BASE 72000 (360 min), NIGHT 12000 (120 min), net 84000 |
| TC-404 | REQ-404 | DRAFT member1 with fresh sourceHash | confirm sourceHash → repeat draft → pay → confirm again | 200 CONFIRMED, 409 PAY_001, 200 PAID, 409 PAY_001; immutable amounts |
| TC-405 | REQ-405 | staff B JWT, member1 CONFIRMED payroll | GET /payrolls/{member1PayrollId} | 403 AUTH_003; no payroll data |
| TC-406 | REQ-404 | member1 DRAFT; approve attendance2 afterwards | confirm using previous sourceHash | 409 PAY_002; DRAFT unchanged |
| TC-407 | REQ-405 | owner A JWT, both stores have records | GET /stores/1/statistics?month=2027-01 | 200 results only store1; lateRate null when approvedCompletedCount=0 |
| TC-208 | REQ-202 | 독립 fixture; 가상 데이터·고정 Clock·권한 준비 | 거리 정확히 100m / 100m+epsilon, 올바른 QR | 100m 이하 허용, 초과 403 ATT_002; 반올림 전 비교 |
| TC-209 | REQ-205 | 독립 fixture; 가상 데이터·고정 Clock·권한 준비 | 같은 attendance에서 두 요청 병렬 | 201 하나, 409 COR_001 하나; generated unique 보장 |
| TC-408 | REQ-403 | 독립 fixture; 가상 데이터·고정 Clock·권한 준비 | 22:00~02:00 실근무, 23:30~00:30 휴게, 시급 12000 | BASE 36000, NIGHT 18000, gross 54000, start month 귀속 |
| TC-409 | REQ-403 | 독립 fixture; 가상 데이터·고정 Clock·권한 준비 | 월~일 예정 900분, 전부 승인 완료, 12000/hr, 일요일 속한 월 | weeklyMinutes=180, WEEKLY 36000; 하나라도 미승인 시 0 |
| TC-410 | REQ-404 | 독립 fixture; 가상 데이터·고정 Clock·권한 준비 | 동일 member DRAFT, 정정 신청과 confirm 병렬 | 정정 먼저면 PAY_002; 확정 먼저면 PAY_001; 원본 일관 |
| TC-411 | REQ-404 | 독립 fixture; 가상 데이터·고정 Clock·권한 준비 | Jan CONFIRMED, OWNER 일정 등록 Jan | 409 PAY_001, 일정/출결 미생성 |
| TC-412 | REQ-403 | 독립 fixture; 가상 데이터·고정 Clock·권한 준비 | 시연 gross 84000, DEMO_CUSTOM 3.3% | deduction 2772; net 81228, 세무 의미 없음 |
| TC-306 | REQ-301 | 독립 fixture; 가상 데이터·고정 Clock·권한 준비 | 6개 사진 또는 5MiB 초과 파일 | 400 VAL_001 or 413 FILE_001; no row/orphan |
| TC-108 | REQ-106 | 독립 fixture; 가상 데이터·고정 Clock·권한 준비 | member1 valid_from 2027-01-15, 기존 open-ended contract | 409 CONFLICT_001; 계약 추가 없음 |

## 통합 테스트
| ID | 흐름 | 기대 |
| --- | --- | --- |
| IT-01 | OWNER 가입/로그인, 매장/QR, 초대 수락, 계약/배정 | 소속과 계약·일정의 FK 일치; STAFF 자기 일정 확인 |
| IT-02 | 출근/퇴근 → OWNER 승인 → 가정산 | 승인 완료 건만 항목에 포함 |
| IT-03 | 정정 요청 및 승인→재검수→가정산→확정→지급→STAFF 명세 | 스냅샷 및 잠금 유지, 확정 뒤 정정 409 |
| IT-04 | URGENT 제보→Clock+2h→scheduler→웹 답변/상태 완료 | 알림 1건, 상태·댓글 확인 |
| IT-05 | 두 OWNER 매장 교차, STAFF 타 근태/이슈/명세 접근 | 권한 위반 403 및 데이터 무변경 |
| IT-06 | 동시 등록 한도·출근·정정/급여 확정 실행 | 데이터 제약과 잠금 일관성 |

## 결과 기입
| ID | 실행일 | 명령·환경 | 결과(PASS/FAIL/NOT_RUN) | 실제값 | 로그/PR | 결함 |
|---|---|---|---|---|---|---|
