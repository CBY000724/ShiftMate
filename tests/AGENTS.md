# Tests — 수용·회귀 검증

루트 AGENTS.md 전부 적용. test-cases.md와 acceptance-cases.json은 수용 기준, docs/traceability.md는 연결표.
- 해당 REQ/BR/operationId와 TC의 사전조건·실행·기대값을 확인한다. 테스트는 독립 가상 fixture, 필요 시 고정 Clock 및 별도 DB 연결로 실행.
- 정상/예외/경계값, 타 매장·타 직원 권한, 롤백·행 수·잠금·금액 불변을 검증한다. 단위/통합/수동 시험을 구분한다.
- 실패하는 테스트의 삭제, assertion 완화, 임의 skip·mock으로 실제 동작 검증 대체 금지. 수용 기준 변경은 L2/CR.
- 결과: ID | 날짜/commit | 환경·명령 | 기대값 | 실제값 | PASS/FAIL/NOT_RUN | 로그·결함. 실행하지 않았거나 환경 장애가 발생한 시험을 성공으로 입력하지 않는다.
- 35 TC 및 IT-01~06 기준을 유지한다. 테스트 파일 추가는 L1 담당 범위에서 가능하나 공식 수용 기준 변경은 승인 필요.
