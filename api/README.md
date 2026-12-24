# API 계약

OpenAPI 3.0.3. JSON 표현은 YAML 1.2 호환이다. x-api-id는 PDF의 API 기능군, operationId는 개별 HTTP 작업. x-requirements는 REQ, x-role은 서비스 접근 정책. 테스트 서버 URL은 예시. Swagger Editor에 붙여 넣거나 OpenAPI Generator 검토에 활용한다.

| API | Method | Path | operationId | 접근 |
| --- | --- | --- | --- | --- |
| 000 | GET | /api/v1/health | health | PUBLIC |
| 101 | POST | /api/v1/auth/signup | signup | PUBLIC |
| 101 | POST | /api/v1/auth/login | login | PUBLIC |
| 102 | POST | /api/v1/auth/refresh | refresh | PUBLIC |
| 102 | POST | /api/v1/auth/logout | logout | AUTH |
| 103 | GET | /api/v1/stores | listStores | OWNER |
| 103 | POST | /api/v1/stores | createStore | OWNER |
| 103 | PATCH | /api/v1/stores/{id} | updateStore | OWNER |
| 104 | POST | /api/v1/stores/{id}/qr | rotateQr | OWNER |
| 105 | POST | /api/v1/stores/{id}/invitations | createInvite | OWNER |
| 105 | POST | /api/v1/invitations/accept | acceptInvite | STAFF |
| 105 | GET | /api/v1/stores/{id}/members | listMembers | OWNER |
| 105 | PATCH | /api/v1/members/{id} | patchMember | OWNER |
| 106 | GET | /api/v1/stores/{id}/shifts | listShifts | OWNER |
| 106 | POST | /api/v1/stores/{id}/shifts | createShift | OWNER |
| 106 | PATCH | /api/v1/shifts/{shiftId} | updateShift | OWNER |
| 107 | GET | /api/v1/members/{id}/contracts | listContracts | OWNER |
| 107 | POST | /api/v1/members/{id}/contracts | createContract | OWNER |
| 108 | GET | /api/v1/stores/{id}/schedules | listSchedules | OWNER |
| 108 | POST | /api/v1/stores/{id}/schedules | createSchedule | OWNER |
| 108 | PATCH | /api/v1/schedules/{id} | updateSchedule | OWNER |
| 201 | GET | /api/v1/me/schedules | mySchedules | STAFF |
| 201 | GET | /api/v1/stores/{id}/attendances | listAttendances | OWNER |
| 201 | GET | /api/v1/me/attendances | myAttendances | STAFF |
| 202 | POST | /api/v1/schedules/{id}/check-in | checkIn | STAFF |
| 203 | POST | /api/v1/schedules/{id}/check-out | checkOut | STAFF |
| 204 | PATCH | /api/v1/attendances/{id}/review | reviewAttendance | OWNER |
| 205 | POST | /api/v1/attendances/{id}/corrections | requestCorrection | STAFF |
| 205 | GET | /api/v1/attendances/{id}/corrections | listCorrections | OWNER 또는 STAFF 본인 |
| 206 | PATCH | /api/v1/corrections/{id}/decision | decideCorrection | OWNER |
| 301 | POST | /api/v1/stores/{id}/feedbacks | createFeedback | STAFF |
| 302 | GET | /api/v1/stores/{id}/feedbacks | listFeedback | OWNER 또는 STAFF 본인 |
| 302 | GET | /api/v1/feedbacks/{id} | getFeedback | OWNER 또는 STAFF 본인 |
| 302 | GET | /api/v1/feedbacks/{id}/attachments/{attachmentId} | downloadAttachment | OWNER 또는 STAFF 본인 |
| 303 | POST | /api/v1/feedbacks/{id}/comments | createComment | OWNER 또는 STAFF 본인 |
| 304 | PATCH | /api/v1/feedbacks/{id}/status | changeFeedbackStatus | OWNER |
| 305 | GET | /api/v1/me/notifications | myNotifications | AUTH |
| 305 | PATCH | /api/v1/notifications/{id}/read | markRead | AUTH |
| 401 | GET | /api/v1/me/payroll-estimate | estimatePayroll | STAFF |
| 402 | POST | /api/v1/stores/{id}/payrolls/draft | draftPayroll | OWNER |
| 402 | GET | /api/v1/stores/{id}/payrolls | listStorePayrolls | OWNER |
| 403 | POST | /api/v1/payrolls/{id}/confirm | confirmPayroll | OWNER |
| 404 | POST | /api/v1/payrolls/{id}/pay | markPaid | OWNER |
| 405 | GET | /api/v1/me/payrolls | myPayrolls | STAFF |
| 405 | GET | /api/v1/payrolls/{id} | getPayroll | OWNER 또는 STAFF 본인 확정 |
| 406 | GET | /api/v1/stores/{id}/statistics | getStatistics | OWNER |

## 응답 예시
```json
{"success":false,"errorCode":"ATT_002","message":"매장 반경 100m 밖에서는 출근 인증을 진행할 수 없습니다."}
```
200/201에는 success,data, 204는 body 없음. API의 JSON 필드 허용/필수와 오류 코드를 맞춘다. JWT 인증자가 매장 소유권 및 사용자 관계를 검증한다.
