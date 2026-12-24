# 요구사항 정의·수용 조건 v0.9.1

| REQ | 담당 | 기능 | 수용 조건 | 화면 | API | DB |
| --- | --- | --- | --- | --- | --- | --- |
| REQ-101 | P1 | 계정 가입 및 로그인 | OWNER/STAFF 분리, 비밀번호 해시, JWT 발급·갱신·로그아웃 | SCR-01/06 | API-101/102 | users, refresh_tokens |
| REQ-102 | P1 | 소속 및 권한 | 매장 OWNER·활성 STAFF 권한 검증, 직원은 본인 정보만 | 전 화면 | 전 API | stores, store_members |
| REQ-103 | P1 | 요금제 한도 | FREE 1/5, PRO 5/20; 활성 기준·동시 등록 시 한도 보장 | SCR-02 | API-103/105 | users, stores, store_members |
| REQ-104 | P1 | 매장·QR 관리 | 매장명·주소·좌표 저장, QR 토큰 발급/재발급 | SCR-02 | API-103/104 | stores |
| REQ-105 | P1 | 초대 및 소속 관리 | 만료·사용된 초대 거부, 가입/소속 생성, 퇴사 비활성 | SCR-02/06 | API-105 | invitations, store_members |
| REQ-106 | P1 | 근무조·계약·배정 | 오픈/미들/마감, 시급·효력일·휴게, 직원별 일정 등록 | SCR-03/07 | API-106/107/108 | shifts, staff_contracts, work_schedules |
| REQ-201 | P2 | 근무표 조회 | 직원 본인 예정·진행 근무 조회; 점주 매장 출결 현황 | SCR-04/07 | API-201 | work_schedules, attendances |
| REQ-202 | P2 | GPS·QR 인증 | 서버에서 좌표 거리와 QR 매장·활성 소속 확인 | SCR-07 | API-202/203 | stores, attendances |
| REQ-203 | P2 | 출퇴근 기록 | 일정별 출근·퇴근 순서 보장, 중복/미출근 퇴근 409 | SCR-07 | API-202/203 | attendances |
| REQ-204 | P2 | 출결 판정·검수 | 지각·조퇴·결근 별도 플래그, 점주 승인 또는 반려 | SCR-04 | API-204 | attendances, work_schedules |
| REQ-205 | P2 | 정정 요청 | 사유와 변경 제안 시간 필수, 점주 승인·반려 및 기록 | SCR-04/08 | API-205/206 | attendance_corrections, attendances |
| REQ-206 | P2 | 급여 반영 통제 | 확정 월과 연결된 출결 변경 불가, 승인 이력 보존 | SCR-04 | API-204/206 | attendances, payroll_items |
| REQ-301 | P3 | 제보 등록 | 유형·내용·긴급도 필수, 선택 사진 첨부 | SCR-09 | API-301 | feedbacks, feedback_attachments |
| REQ-302 | P3 | 목록·검색·답변 | 매장별 유형/상태 조회, 직원 본인 제보와 댓글 | SCR-05/09 | API-302/303 | feedbacks, feedback_comments |
| REQ-303 | P3 | 제보 상태 변경 | 접수→확인중→완료; OWNER만 변경, 완료 후 읽기 전용 | SCR-05 | API-304 | feedbacks |
| REQ-304 | P3 | 긴급 경고 | URGENT 미확인 2시간 경과 시 경고 플래그 및 중복 없는 알림 | SCR-05/09 | API-305 | feedbacks, notifications |
| REQ-401 | P4 | 예상 급여 조회 | STAFF 본인 승인 출결 기반 가정산 표시 | SCR-10 | API-401 | attendances, staff_contracts |
| REQ-402 | P4 | 월별 가정산 | 승인 완료 출결만 집계, 계약 효력일별 단가 스냅샷 | SCR-11 | API-402 | payrolls, payroll_items |
| REQ-403 | P4 | 수당·공제 계산 | 시연 정책 버전 적용, 기본/야간/주휴/공제 항목 및 근거 저장 | SCR-11 | API-402 | payroll_items |
| REQ-404 | P4 | 확정·지급 | DRAFT→CONFIRMED→PAID; 확정 후 데이터 잠금, 지급 시 일시·메모 | SCR-11 | API-403/404 | payrolls, payroll_items |
| REQ-405 | P4 | 명세서·통계 | 직원 본인 확정 명세, 점주 월간 인건비·지각률·제보건수 | SCR-10/12 | API-405/406 | payrolls, attendances, feedbacks |
