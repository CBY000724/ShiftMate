# ShiftMate 백엔드 개발 컨벤션

상태: 팀 공통 필수 기준안 / DEC-13 PENDING(팀 승인 전). 신규 구현·리뷰의 기본안이며 공용 구조 및 의존성 변경은 팀 리뷰를 거친다. 승인된 결정 및 SPEC·업무 규칙·DB/API 계약을 우선한다. 기존 REQ, API, DB, TC 및 담당자 범위를 변경하지 않는다.

## 1. 패키지 구조

기능(도메인) 중심 패키지(Package by Feature)를 적용한다. 프로젝트의 최상위 Java 패키지명은 초기 환경 구성 시 팀에서 확정한다. 아래는 패키지 구조 예시이며 실제 소스가 생성된 것은 아니다.

```text
backend/src/main/java/<base-package>/
├── common/          # 응답, 오류, 보안 설정, 공통 기술 인프라
├── auth/            # P1 계정, 인증, 토큰, 권한
├── store/           # P1 매장, QR, 초대, 소속
├── schedule/        # P1 계약, 근무조, 일정
├── attendance/      # P2 출결, 검수, 정정
├── feedback/        # P3 제보, 댓글, 첨부, 긴급 경고
├── payroll/         # P4 가정산, 확정, 지급, 명세
└── statistics/      # P4 통계
```

각 도메인은 필요한 아래 계층을 가진다. 불필요한 빈 패키지나 사용하지 않는 클래스를 만들지 않는다. 시스템 전체를 최상위 controller/service/repository로 분류하지 않는다.

```text
attendance/
├── controller/     AttendanceController.java
├── service/        AttendanceService.java
├── repository/     AttendanceRepository.java
├── entity/         Attendance.java
└── dto/            CheckInRequest.java, AttendanceResponse.java
```

예시 이름은 설명용이다. 실제 기능과 입출력은 담당 REQ 및 OpenAPI에 맞추며, P1~P4의 기존 역할과 API/DB 소유권은 유지한다.

## 2. 계층별 책임

| 계층 | 필수 책임 | 금지 사항 |
| --- | --- | --- |
| Controller | HTTP 요청 매핑, Bean Validation, 인증 주체 전달, 응답 envelope 및 HTTP 상태 코드 | Repository/EntityManager 직접 호출, SQL·급여 계산·업무 상태 변경 로직 |
| Service | 업무 규칙, 인증 주체의 권한과 소유 확인, 상태 전이, 트랜잭션, DTO 매핑 | HTTP 세부 처리, 권한 확인 생략, 클라이언트가 전달한 actorId 신뢰 |
| Repository | JPA 기반 DB 조회·저장, 소유조건 필터링, 필요한 잠금 및 조회 최적화 | 응답 DTO의 HTTP 포맷 결정, 별도 업무 정책 정의 |
| Entity | DB 매핑, 영속 상태 및 관련 불변 조건 | Controller의 요청/응답 모델로 직접 사용, 토큰·비밀번호 해시 외부 노출 |
| DTO | OpenAPI 계약에 맞는 요청/응답 모델 및 요청 검증 | DB Entity를 상속하거나 영속성 객체를 그대로 노출 |

기본 호출 방향은 Controller → Service → Repository이다. JPA Entity와 DTO는 분리하고, 공통 응답은 `{success:true,data:...}` 또는 `{success:false,errorCode,message}` 형식으로 반환한다. 204는 body를 포함하지 않는다. 전역 예외는 `@RestControllerAdvice`에서 처리하되 인증 필터의 오류도 같은 계약을 따른다.

## 3. 의존성 주입과 도메인 간 협업

- Spring Bean 의존성은 `private final` 필드 및 생성자 주입만 사용한다. 필드 `@Autowired` 및 임의의 setter 주입을 금지한다.
- Lombok 의존성을 팀에서 승인하면 `@RequiredArgsConstructor`를 기본으로 사용한다. 승인 전에는 명시적 생성자로 같은 원칙을 적용한다. 계층마다 인터페이스/구현체를 기계적으로 만들 필요는 없다.
- 다른 도메인의 Controller나 Repository를 직접 호출하지 않는다. 필요한 기능은 해당 도메인의 공개 Service 메서드 또는 리뷰된 조회 계약을 통해 호출한다. 연관 엔티티 매핑은 승인된 DB 계약을 유지한다.
- 서비스 간 양방향 호출 및 순환 의존을 금지한다. 순환 참조 허용 설정으로 문제를 우회하지 않는다. 도메인 경계를 넘는 변경은 관련 담당자가 함께 리뷰한다.
- common은 공통 응답, 예외, 인증 인프라 등 재사용하는 기술 요소에만 사용한다. 도메인 전용 업무 로직을 common에 옮기지 않으며 common이 개별 도메인 서비스에 역의존하지 않도록 한다.
- 근태·정정·급여 확정 등 여러 도메인에 걸친 작업도 원자적 트랜잭션을 유지한다. 기존 `store_members → payroll → attendance → correction` 잠금 순서와 세부 정렬·예외 규칙은 AGENTS.md 및 business-rules.md를 따른다. 잠금을 우회하는 직접 쓰기 또는 별도 트랜잭션으로 분리하는 변경은 금지한다.

## 4. 네이밍 및 코드 스타일

| 종류 | 규칙 | 예시 |
| --- | --- | --- |
| 패키지 | 영문 소문자, 의미 있는 기능명 | `attendance.service` |
| 클래스 | PascalCase, 책임별 접미사 | `AttendanceController`, `AttendanceService`, `AttendanceRepository` |
| Entity | 단수 도메인명 | `Attendance`, `WorkSchedule` |
| DTO | 행위/대상의 목적 + Request/Response, 필요한 조회 DTO는 의미 명시 | `CheckInRequest`, `AttendanceResponse` |
| 메서드·필드 | camelCase, 의미 있는 동사·명사 | `checkIn`, `findById`, `actorId` |
| 상수 | UPPER_SNAKE_CASE | `MAX_DISTANCE_METERS` |
| 테스트 클래스 | 대상 클래스 + Test 또는 IntegrationTest | `AttendanceServiceTest`, `AttendanceIntegrationTest` |
| DB/API | SQL snake_case, API camelCase; 명세 원본 유지 | `check_in_at` ↔ `checkInAt` (매핑 예시) |

- 들여쓰기 공백 4칸, import 명확화, 사용하지 않는 코드/import 제거. 의미 없는 번호나 임의 축약 이름 대신 업무 의미를 표현한다.
- public 메서드는 책임이 분명하도록 구성한다. 업무 규칙의 근거가 필요한 복잡한 계산·잠금에는 관련 BR/REQ를 주석 또는 테스트로 기록한다. 불필요한 주석과 의미 없는 래퍼는 피한다.
- 통화·시간·보안은 기존 계약의 BigDecimal/UTC/KST/토큰 보호 원칙을 그대로 사용한다. Entity 전체에 자동 toString/equals 등을 생성하여 민감정보 노출·순환 참조를 일으키지 않도록 주의한다.

## 5. 테스트 패키지 및 검증

`backend/src/test/java/<base-package>/`는 운영 코드의 도메인 중심 패키지를 따라 구성하며 테스트 목적에 따라 필요한 계층을 사용한다.

```text
attendance/
├── controller/AttendanceControllerTest.java
├── service/AttendanceServiceTest.java
├── repository/AttendanceRepositoryTest.java
└── AttendanceIntegrationTest.java
```

- Controller: HTTP 입출력·유효성·상태 코드·인증/권한 오류 계약 검증.
- Service: 업무 규칙·상태 전이·경계값·권한 및 예외 처리 검증.
- Repository/통합: 실제 MySQL 호환 환경에서 소유권 필터·제약·잠금·롤백 및 동시성 검증. 테스트 DB는 기존 TC 기준의 Testcontainers/MySQL 또는 전용 테스트 DB를 사용한다.
- 관련 TC 및 IT는 tests/test-cases.md와 tests/acceptance-cases.json을 근거로 사용한다. 단위 테스트만 성공한 것으로 DB 동시성·통합 검증을 완료했다고 주장하지 않는다.
- 고정 Clock과 독립 fixture, 가상 계정을 사용한다. JPA N+1, 무제한 조회, 민감정보 로그 여부를 점검한다. 테스트 실패/미실행을 반드시 기록한다.

## 6. 협업 및 PR 체크리스트

- [ ] 담당 REQ/API/TC 및 도메인 경계를 지켰는가?
- [ ] Controller/Service/Repository/Entity/DTO의 책임 및 명명 규칙을 지켰는가?
- [ ] 생성자 주입, 공개 서비스 계약, 순환 의존 금지를 지켰는가?
- [ ] 소유권·권한·유효성 검사·오류 응답·트랜잭션·잠금 규칙을 지켰는가?
- [ ] 해당 테스트의 실제 명령과 PASS/FAIL/NOT_RUN을 기록했는가?
- [ ] 공용 구조, 의존성, DB/API 계약 변경은 관련 담당자 리뷰 및 승인 기록을 남겼는가?
- [ ] 코드·로그·스크린샷에 개인정보와 비밀정보가 없으며 알려진 결함을 보고했는가?

PR은 `feature/REQ-xxx-*`에서 develop으로 통합하고, main은 배포용으로 운영한다. 변경 파일·REQ/API/TC·실제 테스트 결과를 명시한다. AI 생성 코드도 같은 기준으로 사람이 검토한다.
