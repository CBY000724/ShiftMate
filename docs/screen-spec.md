# 화면 상세 동작

공통: 로딩 중 중복 클릭 비활성, 실패 시 기존 입력 유지, 401 로그인, 403 권한 안내, 409 최신 데이터 다시 불러오기. 모든 입력 서버 검증 필수, 권한 없는 화면 비표시.

| SCR | 화면 | 입력/표시 | 이벤트/검증 | API |
| --- | --- | --- | --- | --- |
| SCR-01 | OWNER 로그인 | email,password | 로그인→매장 목록; 401 표기 | 101 |
| SCR-02 | 매장/직원 관리 | name,address,lat,lng; 초대/활성 상태 | 매장 추가/수정/QR 발급; 코드 1회 표시; 초대 생성; 403 한도; 비활성 전 확인 | 103,104,105 |
| SCR-03 | 근무조건/편성 | shift start/end; contract validity, hourlyRate, policyCode; schedule start/end/break | 계약·일정 등록; 겹침/확정월 오류 표시; 409 시 refresh | 106,107,108 |
| SCR-04 | 출결 검수 | 날짜·상태 필터, note, decision | 조회, APPROVE/REJECT, 정정 결정; 확정월 버튼 비활성; 오류 상세 | 201,204,206 |
| SCR-05 | 이슈 보드 | category,status,urgency; body | 목록, 댓글, 확인/완료, 경고 표시; 완료 후 읽기 전용 | 302,303,304,305 |
| SCR-06 | STAFF 가입·로그인 | email,password,name,invite code | 가입→로그인→초대 수락(24h); 권한 오류 표시 | 101,105 |
| SCR-07 | 오늘의 근무 | 일정·status, GPS(lat,lng), QR token | 권한 요청, 스캔, 서버 인증; 중복 탭 방지; 403/409 표시 | 201,202,203 |
| SCR-08 | 정정 요청 | proposedIn/Out, reason | 사유·변경시각 검증, 신청, 대기/결과; 잠금월 비활성 | 205,201 |
| SCR-09 | 직원 제보 | category,urgency,title,body, photos | 등록, 목록, 내 제보 댓글, 내 알림; 파일 제한 | 301,302,303,305 |
| SCR-10 | 직원 급여 | month | 예상/확정 분리, 본인 급여만, 지급 표시 | 401,405 |
| SCR-11 | 점주 급여 | month, payId, paymentMemo | 가정산, 제외 건수, item 근거, 확정/지급 확인 모달, 409 재산정 안내 | 402,403,404,405 |
| SCR-12 | 통계 | month | 월/매장 선택, 실제 지급액/확정액 구분, 지각률 분모 설명, 이슈 건수 | 406 |
