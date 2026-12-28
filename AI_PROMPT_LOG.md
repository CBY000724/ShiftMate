# AI 활용 및 역검증 일지
현재 실제 구현·실행 이력 없음. 이 표의 한 행은 프롬프트/작업 단위, 코드 생성 후 실제 verification을 별도 기록.
| LOG | 시간 | AI/도구 | SPEC version | REQ | Prompt/응답 요약 | 파일·PR | 사람이 변경한 내용 | 테스트 명령/결과 | 리뷰어 |
|---|---|---|---|---|---|---|---|---|---|
| LOG-___ | | | | | | | | NOT_RUN | |
| LOG-001 | 2026-12-24 (KST) | ChatGPT | v0.9.1 | 공통 설계 규칙 (DEC-13) | 도메인별 패키지·계층·명명·주입·테스트 규칙 명문화 | AGENTS.md, SPEC.md, README.md, docs/architecture.md, docs/decisions.md, docs/development-conventions.md | 사용자 요청 반영; 팀 검토 PENDING | PowerShell Test-Path, Get-Content 및 Select-String 문서 확인 PASS(6개 파일); 애플리케이션/TC NOT_RUN | PENDING |
| LOG-002 | 2026-12-24 (KST) | ChatGPT | v0.9.1 | 공통 개발 환경 (관련 REQ-101/301, API-101/102/301, TC-101/301; 기능 구현 아님) | develop의 Git 제외 규칙과 비밀값 없는 환경변수 템플릿, 로컬 설정 안내 작성 | .gitignore, .env.example, README.md, AI_PROMPT_LOG.md | 사용자 브랜치 전환; 설정 이름/실행 바인딩 팀 리뷰 PENDING | git check-ignore --no-index -q: 제외 22건/포함 12건 PASS; 비밀값 공란 3건 PASS; git diff --check PASS; 기존 .idea/.gitignore tracked 확인(추적 해제 미수행); 앱 실행/TC NOT_RUN | PENDING |
| LOG-003 | 2026-12-24 (KST) | ChatGPT | v0.9.1 | 공통 백엔드 초기화(DEC-01/13; 관련 REQ-101/102, API-000/101/102, TC-101; 기능 미구현) | Java 17 호환, Boot 3.5.8/Gradle 8.14.2 후보, 필요한 의존성·환경변수 설정·smoke test 골격 작성 | backend/ (10개 파일), README.md, AI_PROMPT_LOG.md | 버전·패키지 및 의존성 팀 리뷰 PENDING | JDK 21.0.2에서 Gradle wrapper 생성 PASS; gradle --offline -p backend clean build FAIL(Spring Security 캐시 누락); gradle -p backend build FAIL(Maven Central DNS); git diff --check 및 파일 존재 확인 PASS; compile/test/Java 17 실행 NOT_RUN(의존성 해석 실패) | PENDING |

| LOG-004 | 2026-12-24 (KST) | ChatGPT | v0.9.1 | 공통 Java 환경 변경 (DEC-01; 관련 REQ-101/102, API-000/101/102, TC-101/102; 기능 미구현) | Java 21 LTS toolchain/release/Gradle daemon 명시, 로컬 IntelliJ SDK 및 명세·CI/Docker 기준안 동기화 | backend/build.gradle, backend/gradle/gradle-daemon-jvm.properties, backend/README.md, README.md, SPEC.md, docs/decisions.md, docs/architecture.md, .idea/misc.xml(로컬), AI_PROMPT_LOG.md | 사용자 요청 반영; DEC-01 팀 리뷰 PENDING; PDF v0.9 및 이전 이력 보존 | JDK 21.0.2: 기본 Gradle 캐시 접근 거부; 임시 캐시 사용 후 gradlew.bat --version PASS, gradlew.bat --offline --no-daemon javaToolchains clean build: toolchain/compileJava/bootJar/compileTestJava PASS, class major 65 확인; test Java attach pipe 접근 오류 후 중단, 전체 build/test 미완료; 업무 TC/DB/배포 NOT_RUN; git diff --check PASS | PENDING |

| LOG-005 | 2026-12-24 (KST) | ChatGPT | v0.9.1 | 백엔드 초기 환경 재검증 (DEC-01/13; 관련 REQ-101/102, API-000/101/102, TC-101/102; 기능 미구현) | 기존 소스 및 테스트 그대로 전체 Gradle 빌드 재실행; 격리 환경의 동적 attach 오류를 피하기 위해 임시 init 스크립트로 Test JVM에 Mockito 5.17.0 javaagent 사전 로딩 | backend/README.md, AI_PROMPT_LOG.md (테스트 증빙: backend/build/test-results/test 및 backend/build/reports/tests/test, Git 제외) | 소스·의존성·빌드 설정 변경 없음; 팀 승인 PENDING | JDK 21.0.2, 임시 GRADLE_USER_HOME, GRADLE_RO_DEP_CACHE 사용; gradlew.bat --offline --no-daemon -I $init clean build --stacktrace: BUILD SUCCESSFUL in 52s (8 tasks executed, exit 0); contextLoads() 1 PASS, 실패/오류/스킵 0; class major 65, bootJar 확인; init 없는 일반 환경·업무 TC·DB·배포 NOT_RUN; git diff --check PASS | PENDING |

| LOG-006 | 2026-12-24 (KST) | ChatGPT | v0.9.1 | 공통 React 초기 환경 (관련 REQ-101/102, API-101/102, SCR-01, TC-101/102; 기능 미구현) | OWNER 웹 Vite/React/JavaScript 초기 골격, 공개 API 주소 설정 및 폴더 구조 적용; Node/React/Vite 버전 후보 및 lockfile 지정 | frontend/ (14개 파일), README.md, AI_PROMPT_LOG.md | 사용자 요청 반영; 버전 및 의존성 팀 리뷰 PENDING; API/DB 변경 없음 | Node 24.22.3/npm 11.19.1; 기존 npm 캐시 사본에서 npm install --offline --cache $cache --no-audit --no-fund PASS; npm run build PASS(Vite 8.3.8, dist 생성), npm ls --depth=0 PASS, lockfile v3 및 직접 버전 대조 PASS, API 설정 node --check PASS, dev server / 및 /src/main.jsx HTTP 200 PASS, Git 제외 규칙 및 git diff --check PASS; 브라우저 렌더링/일반 npm ci/감사/API/업무 TC NOT_RUN | PENDING |

| LOG-007 | 2026-12-28 (KST) | ChatGPT | v0.9.1 | 공통 AI 운영 기준 (DEC-14 신규 제안, 기능 구현 아님) | L1/L2/L3 권한, 작업 절차, 중단 조건, 검증 및 하위 AGENTS 5개 개정 패치 작성 | AGENTS.md, backend/frontend/api/database/tests 각 AGENTS.md, docs/decisions.md, README.md, AI_PROMPT_LOG.md | 사용자 요청 반영; 팀 승인·실제 적용 별도 | git apply --check PASS(현재 develop 기준, 실제 적용 안 함), 업무 TC/앱 빌드 NOT_RUN(문서 작업) | PENDING |

## PR 체크
- [ ] REQ/TC 링크
- [ ] API/DB 계약과 실제 구현 일치
- [ ] 도메인 패키지·계층 책임·생성자 주입·의존 방향 및 명명 규칙 확인 (docs/development-conventions.md)
- [ ] 본인/매장 권한·오류·rollback
- [ ] 우연한 성공 아닌 경계/동시성 검사
- [ ] 로그/스크린샷 증빙 및 잔여 결함
- [ ] CR/DEC 승인 기록
