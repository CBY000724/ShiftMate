# API — 인터페이스 계약

루트 AGENTS.md 전부 적용. openapi.yaml은 HTTP 계약의 정본이다.
- /api/v1 접두사, operationId, x-requirements, 요청/응답 필수값·타입·nullable·오류 코드, 권한 및 페이지 규격을 보존한다.
- 신규 API·필드·enum·경로 삭제/이름 변경·상태 코드 또는 보안 계약 변경은 L2/CR. 승인 전 기존 계약 유지. 호환성 분석 후 영향 BE/FE/Flutter·TC·RTM 담당 리뷰.
- 응답 성공/오류 envelope, 204 무본문, camelCase, ISO 8601 offset을 준수. 서버 인가 및 소유권 검증 생략 금지.
- 승인된 변경은 OpenAPI·REQ/BR·RTM·TC·관련 코드 함께 갱신. 공식 validator 및 실제 응답 비교가 실행되지 않았다면 별도 NOT_RUN 기록.
- 기존 46작업/40 schema는 정적 명세 기준이며 구현 완료 건수가 아니다. 변경 시 실제 집계 및 검증 근거 갱신.
