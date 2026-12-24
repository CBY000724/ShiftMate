# Repository instructions — ShiftMate
## 작업 규칙
- 먼저 SPEC.md, docs/decisions.md, 담당 REQ 및 해당 TC를 읽는다. 승인 전 정책은 PENDING이라고 표시; 실제 급여 적합성을 주장하지 않는다.
- 우선순위: 승인된 decisions/CR > SPEC + business-rules > schema.sql 및 OpenAPI(각각 DB/API 계약) > 상세 화면·TC > PDF v0.9. 모순을 발견하면 수정 전 보고.
- P1~P4의 담당 범위를 유지. 공용 구조/스키마/API 경로 변경은 리뷰 필요, 기존 필드 임의 삭제·추가 금지.
- API prefix /api/v1. 성공 envelope {success:true,data:...}; 오류 {success:false,errorCode,message}. 204는 body 없음. OpenAPI의 camelCase와 DB snake_case 매핑.
- 인증 actorId는 JWT sub에서 얻는다. ownerId/userId를 요청값으로 신뢰하지 않는다. 메서드/서비스 권한과 소유권 필터링 둘 다 적용.
- 근태·정정·확정은 트랜잭션. 동일 직원의 작업은 store_members row를 먼저 잠금 후 payroll·attendance·correction 순으로 잠근다. 예외에도 데이터가 변경되지 않아야 한다.
- 비밀번호 BCrypt, refresh/QR/invite 원문 미저장, 환경변수로 시크릿 주입. 로그에 개인정보/토큰 금지.
- 시간은 UTC DATETIME(6) 저장·ISO 8601 offset API, KST 업무일. 금액 BigDecimal/DECIMAL(14,2) 및 정의된 rounding. 프론트 계산 금지(표시는 가능).
- Bean Validation, @RestControllerAdvice, constructor injection(private final), DTO/Entity 분리. JPA N+1 점검. 테스트 실패를 숨기지 않는다.
## 필수 개발 컨벤션 (팀 공통 기준안, DEC-13 팀 승인 PENDING)
- 백엔드는 기능(도메인) 중심 패키지 구조(Package by Feature)를 적용한다. 전체 기능을 최상위 controller/service/repository로 묶지 않는다.
backend/src/main/java/.../{common,auth,store,schedule,attendance,feedback,payroll,statistics}
각 도메인 내부는 controller/service/repository/entity/dto로 책임을 분리한다. 필요한 계층만 생성하고 공통 인프라는 common에 둔다.
- Controller → Service → Repository 방향을 유지한다. Controller에서 Repository/EntityManager를 직접 호출하거나 업무 로직을 처리하지 않는다. Entity를 API 응답으로 직접 노출하지 않는다.
- 의존성은 private final 생성자 주입을 사용한다. Lombok 사용이 승인된 경우 @RequiredArgsConstructor를 기본으로 하고, 미승인 시 명시적 생성자를 작성한다. 필드 주입(@Autowired)은 금지한다.
- 클래스·메서드·DTO 명명 규칙, 도메인 간 공개 서비스 계약, 순환 의존 금지, 테스트 패키지 구조 및 PR 체크 기준은 docs/development-conventions.md를 따른다. 공용 구조 변경은 팀 리뷰 후 적용한다.
frontend/src/{api,auth,pages,components}; mobile/lib/{api,auth,features}.
Git main(배포), develop(통합), feature/REQ-xxx-*.
## PR/완료
REQ-ID, API-ID 및 TC-ID, 변경 파일, 실제 테스트 명령·결과, 미검증/알려진 결함 기재. 구현은 테스트 통과 및 리뷰 후 완료. 실제 배포/법적 검증 없이 성공 주장 금지. AI 생성 파일도 사람이 검토한다.
