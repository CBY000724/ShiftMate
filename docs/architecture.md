# 시스템 아키텍처 / 통합 계약
```mermaid
flowchart TB
 W[React OWNER] -->|HTTPS JWT| S[Spring Boot REST]
 A[Flutter STAFF] -->|HTTPS JWT| S
 S --> D[(MySQL)]
 S --> F[Private file storage]
 S --> J[Scheduler: absence + urgent alerts]
 G[GitHub Actions] --> B[Docker image] --> S
```
서비스 계층에서 권한·트랜잭션 적용, Repository는 매장/사용자 소유조건을 쿼리에서 검증. Nginx/서버 HTTPS, CORS는 설정된 웹 origin만. Docker compose 개발 서버 + MySQL 후보. 운영 DB는 영속 볼륨/백업 확인. 배포 시 /api/v1/health는 민감 정보 없는 상태만, CI의 Java test, React build, Flutter analyze/test, OpenAPI 계약 점검. 운영 플랫폼 및 파일 보존 기간은 미정.
## 도메인 ERD (DDL 기준)
```mermaid
erDiagram
 USERS ||--o{ STORES : owns
 USERS ||--o{ REFRESH_TOKENS : has
 USERS ||--o{ STORE_MEMBERS : joins
 STORES ||--o{ STORE_MEMBERS : includes
 STORES ||--o{ INVITATIONS : issues
 STORES ||--o{ SHIFTS : defines
 STORE_MEMBERS ||--o{ STAFF_CONTRACTS : contracts
 STORE_MEMBERS ||--o{ WORK_SCHEDULES : assigned
 SHIFTS ||--o{ WORK_SCHEDULES : template
 WORK_SCHEDULES ||--|| ATTENDANCES : records
 ATTENDANCES ||--o{ ATTENDANCE_CORRECTIONS : changes
 STORES ||--o{ FEEDBACKS : receives
 FEEDBACKS ||--o{ FEEDBACK_ATTACHMENTS : has
 FEEDBACKS ||--o{ FEEDBACK_COMMENTS : has
 FEEDBACKS ||--o{ NOTIFICATIONS : emits
 STORE_MEMBERS ||--o{ PAYROLLS : earns
 PAYROLLS ||--o{ PAYROLL_ITEMS : contains
 ATTENDANCES o|--o{ PAYROLL_ITEMS : basis
 PAYROLLS o|--o{ ATTENDANCES : locks
```
FK 세부는 database/schema.sql. 감사 로그는 소유/계정/대상 참조, payload에 민감정보 저장 금지.
