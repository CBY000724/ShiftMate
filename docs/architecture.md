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
서비스 계층에서 권한·트랜잭션 적용, Repository는 매장/사용자 소유조건을 쿼리에서 검증. Nginx/서버 HTTPS, CORS는 설정된 웹 origin만. Docker compose 개발 서버 + MySQL 후보. 운영 DB는 영속 볼륨/백업 확인. 배포 시 /api/v1/health는 민감 정보 없는 상태만, CI의 JDK 21 Java test, React build, Flutter analyze/test, OpenAPI 계약 점검. 백엔드 및 향후 Docker 빌드·실행 환경은 Java 21 LTS 기준안(DEC-01 PENDING)을 사용한다. 운영 플랫폼 및 파일 보존 기간은 미정.

## 백엔드 패키지 및 계층 아키텍처
도메인 중심 패키지(Package by Feature)로 auth/store/schedule/attendance/feedback/payroll/statistics를 분리하고, 각 내부에 controller/service/repository/entity/dto를 필요한 만큼 구성한다. 공통 기술 인프라는 common에 둔다. 자세한 명명·의존성·테스트·리뷰 규칙은 [개발 컨벤션](development-conventions.md)을 참조한다(DEC-13, 팀 승인 PENDING).

```mermaid
flowchart LR
  Client[Web / App] --> C[Controller: 요청 검증과 응답]
  C --> S[Service: 권한과 업무 규칙·트랜잭션]
  S --> R[Repository: 소유권 조건과 DB 접근]
  R --> D[(MySQL)]
```

Controller와 Service의 입출력 계약은 DTO로 표현하고 Entity는 영속성 모델로 관리한다. 도메인 간 호출은 합의된 공개 서비스 계약을 사용하며 순환 의존을 금지한다. 기존 동시성 잠금 순서와 데이터 변경의 원자성을 유지한다.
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
