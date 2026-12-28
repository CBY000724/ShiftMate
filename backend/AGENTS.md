# Backend — 공통 기술 및 도메인 규칙

루트 AGENTS.md 전부 적용. DEC-01/13 및 docs/development-conventions.md의 승인 상태 유지.
- 기존 Java 21 toolchain/release, Spring Boot 3.5.8 설정 및 Gradle wrapper를 사용한다. 신규 의존성, 빌드 설정, 환경 바인딩 변경은 L2.
- 실제 base package와 기존 디렉터리 확인 후 기능별 패키지(controller/service/repository/entity/dto)를 구성한다. 불필요한 빈 패키지나 강제 인터페이스 생성 금지.
- Controller는 HTTP·Validation·인증 주체 전달, Service는 소유권·업무 규칙·트랜잭션, Repository는 조회·저장·잠금. DTO/Entity 분리 및 생성자 주입.
- 도메인 간 직접 타 Repository 호출·순환 의존·권한 생략 금지. 공통 수정은 L2.
- P1: 활성 소속·등록 한도·초대 사용을 원자적으로 처리. JWT actor 기준 인가.
- P2: GPS 서버 계산/QR 검증, 상태 전이·정정·월 확정 잠금. 임의 상태나 자동 퇴근 금지.
- P3: 제보/첨부 소유권, 비공개 저장, 긴급 경고의 중복 방지.
- P4: 승인 COMPLETED 및 정정 미진행 출결만 급여 반영. config/payroll-policy.json 정본 사용. source hash와 스냅샷 보존, 확정 후 변경 금지, 실제 송금 없음. 상세 근거는 business-rules/DEC-02,05~07,11~12.
- 동일 직원 쓰기 잠금 순서는 루트 및 business-rules를 따르고 외부 IO는 트랜잭션 밖에서 처리한다.
- Windows 검증: backend에서 .\gradlew.bat test 또는 .\gradlew.bat build. 단위/통합 테스트 분리, 실제 MySQL이 필요한 제약/동시성 검증은 독립 테스트 DB·가상 데이터·별도 연결·고정 Clock 사용. 환경 장애는 FAIL/NOT_RUN으로 기록. 테스트/보안 설정 완화로 통과 처리 금지.
