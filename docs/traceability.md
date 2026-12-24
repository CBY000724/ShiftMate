# RTM · 요구사항 추적표

| REQ | 담당 | SCR | API 기능군 | DB | TC |
| --- | --- | --- | --- | --- | --- |
| REQ-101 | P1 | SCR-01/06 | API-101/102 | users, refresh_tokens | TC-101 |
| REQ-102 | P1 | 전 화면 | 전 API | stores, store_members | TC-102 |
| REQ-103 | P1 | SCR-02 | API-103/105 | users, stores, store_members | TC-103, TC-107 |
| REQ-104 | P1 | SCR-02 | API-103/104 | stores | TC-104 |
| REQ-105 | P1 | SCR-02/06 | API-105 | invitations, store_members | TC-105 |
| REQ-106 | P1 | SCR-03/07 | API-106/107/108 | shifts, staff_contracts, work_schedules | TC-106, TC-108 |
| REQ-201 | P2 | SCR-04/07 | API-201 | work_schedules, attendances | TC-201 |
| REQ-202 | P2 | SCR-07 | API-202/203 | stores, attendances | TC-202, TC-208 |
| REQ-203 | P2 | SCR-07 | API-202/203 | attendances | TC-203, TC-207 |
| REQ-204 | P2 | SCR-04 | API-204 | attendances, work_schedules | TC-204 |
| REQ-205 | P2 | SCR-04/08 | API-205/206 | attendance_corrections, attendances | TC-205, TC-209 |
| REQ-206 | P2 | SCR-04 | API-204/206 | attendances, payroll_items | TC-206 |
| REQ-301 | P3 | SCR-09 | API-301 | feedbacks, feedback_attachments | TC-301, TC-306 |
| REQ-302 | P3 | SCR-05/09 | API-302/303 | feedbacks, feedback_comments | TC-302 |
| REQ-303 | P3 | SCR-05 | API-304 | feedbacks | TC-303 |
| REQ-304 | P3 | SCR-05/09 | API-305 | feedbacks, notifications | TC-304, TC-305 |
| REQ-401 | P4 | SCR-10 | API-401 | attendances, staff_contracts | TC-401 |
| REQ-402 | P4 | SCR-11 | API-402 | payrolls, payroll_items | TC-402 |
| REQ-403 | P4 | SCR-11 | API-402 | payroll_items | TC-403, TC-408, TC-409, TC-412 |
| REQ-404 | P4 | SCR-11 | API-403/404 | payrolls, payroll_items | TC-404, TC-406, TC-410, TC-411 |
| REQ-405 | P4 | SCR-10/12 | API-405/406 | payrolls, attendances, feedbacks | TC-405, TC-407 |

모든 요구사항은 구현 전. API의 세부 operationId는 api/README.md 및 OpenAPI x-requirements 참조. BR-01~08 역검증은 TC-103,107 / 202,208 / 203,207 / 205,402 / 403,408,409,412 / 206,404,410,411 / 304,305 / 102,302,405.
