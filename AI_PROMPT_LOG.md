# AI 활용 및 역검증 일지
현재 실제 구현·실행 이력 없음. 이 표의 한 행은 프롬프트/작업 단위, 코드 생성 후 실제 verification을 별도 기록.
| LOG | 시간 | AI/도구 | SPEC version | REQ | Prompt/응답 요약 | 파일·PR | 사람이 변경한 내용 | 테스트 명령/결과 | 리뷰어 |
|---|---|---|---|---|---|---|---|---|---|
| LOG-___ | | | | | | | | NOT_RUN | |
| LOG-001 | 2026-12-24 (KST) | ChatGPT | v0.9.1 | 공통 설계 규칙 (DEC-13) | 도메인별 패키지·계층·명명·주입·테스트 규칙 명문화 | AGENTS.md, SPEC.md, README.md, docs/architecture.md, docs/decisions.md, docs/development-conventions.md | 사용자 요청 반영; 팀 검토 PENDING | PowerShell Test-Path, Get-Content 및 Select-String 문서 확인 PASS(6개 파일); 애플리케이션/TC NOT_RUN | PENDING |
| LOG-002 | 2026-12-24 (KST) | ChatGPT | v0.9.1 | 공통 개발 환경 (관련 REQ-101/301, API-101/102/301, TC-101/301; 기능 구현 아님) | develop의 Git 제외 규칙과 비밀값 없는 환경변수 템플릿, 로컬 설정 안내 작성 | .gitignore, .env.example, README.md, AI_PROMPT_LOG.md | 사용자 브랜치 전환; 설정 이름/실행 바인딩 팀 리뷰 PENDING | git check-ignore --no-index -q: 제외 22건/포함 12건 PASS; 비밀값 공란 3건 PASS; git diff --check PASS; 기존 .idea/.gitignore tracked 확인(추적 해제 미수행); 앱 실행/TC NOT_RUN | PENDING |
| LOG-003 | 2026-12-24 (KST) | ChatGPT | v0.9.1 | 공통 백엔드 초기화(DEC-01/13; 관련 REQ-101/102, API-000/101/102, TC-101; 기능 미구현) | Java 17 호환, Boot 3.5.8/Gradle 8.14.2 후보, 필요한 의존성·환경변수 설정·smoke test 골격 작성 | backend/ (10개 파일), README.md, AI_PROMPT_LOG.md | 버전·패키지 및 의존성 팀 리뷰 PENDING | JDK 21.0.2에서 Gradle wrapper 생성 PASS; gradle --offline -p backend clean build FAIL(Spring Security 캐시 누락); gradle -p backend build FAIL(Maven Central DNS); git diff --check 및 파일 존재 확인 PASS; compile/test/Java 17 실행 NOT_RUN(의존성 해석 실패) | PENDING |

| LOG-004 | 2026-12-24 (KST) | ChatGPT | v0.9.1 | 공통 Java 환경 변경 (DEC-01; 관련 REQ-101/102, API-000/101/102, TC-101/102; 기능 미구현) | Java 21 LTS toolchain/release/Gradle daemon 명시, 로컬 IntelliJ SDK 및 명세·CI/Docker 기준안 동기화 | backend/build.gradle, backend/gradle/gradle-daemon-jvm.properties, backend/README.md, README.md, SPEC.md, docs/decisions.md, docs/architecture.md, .idea/misc.xml(로컬), AI_PROMPT_LOG.md | 사용자 요청 반영; DEC-01 팀 리뷰 PENDING; PDF v0.9 및 이전 이력 보존 | JDK 21.0.2: 기본 Gradle 캐시 접근 거부; 임시 캐시 사용 후 gradlew.bat --version PASS, gradlew.bat --offline --no-daemon javaToolchains clean build: toolchain/compileJava/bootJar/compileTestJava PASS, class major 65 확인; test Java attach pipe 접근 오류 후 중단, 전체 build/test 미완료; 업무 TC/DB/배포 NOT_RUN; git diff --check PASS | PENDING |

## PR 체크
- [ ] REQ/TC 링크
- [ ] API/DB 계약과 실제 구현 일치
- [ ] 도메인 패키지·계층 책임·생성자 주입·의존 방향 및 명명 규칙 확인 (docs/development-conventions.md)
- [ ] 본인/매장 권한·오류·rollback
- [ ] 우연한 성공 아닌 경계/동시성 검사
- [ ] 로그/스크린샷 증빙 및 잔여 결함
- [ ] CR/DEC 승인 기록
