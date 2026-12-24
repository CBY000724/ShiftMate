# ShiftMate Backend

Spring Boot REST API 기본 프로젝트. DEC-01 및 DEC-13은 팀 승인 대기(PENDING) 상태이며, 아래 버전 및 패키지명은 초기 개발 후보 설정이다.

| 항목 | 설정 |
| --- | --- |
| Java | Java 21 LTS toolchain (`--release 21`); 개발·빌드·테스트·실행 JDK 21 |
| Spring Boot | 3.5.8 (초기 패치 후보, 최신 버전이라는 의미 아님) |
| Gradle | 8.14.2 Wrapper, Groovy DSL |
| 패키지 | `com.shiftmate.backend` |
| 의존성 | Spring Web, Spring Security, Spring Data JPA, Validation, MySQL JDBC, Spring Boot Test |

Spring Boot BOM으로 의존성 버전을 관리한다. Lombok은 팀 승인 전이므로 현재 추가하지 않는다. JWT, Swagger 및 업무별 추가 의존성은 해당 기능에서 리뷰 후 구성한다.

## 개발 구조

운영 Java 소스는 `src/main/java/com/shiftmate/backend/`, 테스트는 `src/test/java/com/shiftmate/backend/`에 위치한다. 각 기능 구현 시 `common`, `auth`, `store`, `schedule`, `attendance`, `feedback`, `payroll`, `statistics` 도메인 및 필요한 계층을 생성한다. 빈 도메인 패키지나 가짜 업무 클래스를 미리 생성하지 않는다. 자세한 기준은 루트 `AGENTS.md`와 `docs/development-conventions.md`를 참조한다.

## 빌드 및 테스트

JDK 21 설치 후 `JAVA_HOME`과 `PATH`를 해당 JDK로 지정하고 `backend`에서 실행한다. `gradle/gradle-daemon-jvm.properties`로 Gradle daemon의 JDK 21을 지정하고, Java toolchain과 `--release 21`로 컴파일 및 테스트 JDK를 통일한다. IntelliJ에서 Project SDK 및 Gradle JVM도 21로 선택한다. `java -version`과 Wrapper 버전 출력에서 JDK 21 사용을 확인한다.

Windows PowerShell (설치된 JDK 21 경로에 맞춰 지정):

```powershell
$env:JAVA_HOME = 'C:\path\to\jdk-21'
$env:Path = "$env:JAVA_HOME\bin;$env:Path"
java -version
cd backend
.\gradlew.bat --version
.\gradlew.bat test
.\gradlew.bat build
```

Git Bash / Linux / macOS:

```bash
cd backend
bash ./gradlew test
bash ./gradlew build
```

최초 실행에는 Gradle 및 의존성 다운로드가 필요할 수 있다. 현재 `contextLoads`는 DB 자동 설정을 테스트에서만 제외한 기본 Spring Context smoke test이다. 실제 DB, 보안, API, 업무 기능 및 동시성 검증을 의미하지 않는다.

이전 Java 17 기준 초기 검증 기록(이력 보존): 설치된 JDK 21.0.2에서 Gradle 8.14.2 Wrapper 생성은 PASS. `gradle --offline -p backend clean build`는 Spring Security 3.5.8 캐시 누락으로 FAIL, 일반 `gradle -p backend build`는 Maven Central 호스트 이름 확인 실패로 FAIL(컴파일 단계 의존성 해석 실패). 테스트 및 Java 17 런타임은 NOT_RUN. 인터넷을 사용할 수 있는 개발 환경에서 Wrapper로 다시 빌드하고 결과를 기록해야 한다.

Java 21 전환 검증(2026-12-24 KST): 기본 Gradle 캐시는 접근 권한 오류로 사용 불가하여 임시 `GRADLE_USER_HOME`에 기존 캐시를 복사한 후 JDK 21.0.2에서 `gradlew.bat --version` 및 `gradlew.bat --offline --no-daemon javaToolchains clean build`를 실행했다. Wrapper/daemon JDK 21 확인, `compileJava`, `bootJar`, `compileTestJava` PASS; 클래스 major version 65 확인. `test` 단계에서 Java attach pipe 접근 권한 오류가 발생해 대기 후 중단했다(전체 build/test PASS 아님). 실제 DB·업무 API·배포 검증 NOT_RUN. 팀원의 일반 개발 환경에서 `gradlew.bat clean build` 재검증 필요.

Java 21 전체 재검증(2026-12-24 KST): 임시 `GRADLE_USER_HOME` 및 기존 캐시를 읽기 전용으로 사용(`GRADLE_RO_DEP_CACHE`). 이전 attach 접근 오류를 피하기 위해 임시 Gradle init 스크립트에서 `Test` JVM에 실행 시점 classpath의 `mockito-core-5.17.0.jar`를 `-javaagent`로 지정했다. 프로젝트 빌드 설정·소스·테스트 코드는 변경하지 않았다. `gradlew.bat --offline --no-daemon -I $init clean build --stacktrace` 결과 `BUILD SUCCESSFUL in 52s`(8 tasks executed, exit 0), `contextLoads()` 1건 PASS / 실패·오류·스킵 0, major version 65 및 bootJar 확인. 일반 개발 환경의 별도 init 스크립트 없는 `clean build` 재현은 미검증이며 실제 MySQL·업무 TC·배포는 NOT_RUN.

## 환경 설정 및 실행 제한

- 루트 README의 `.env.example`을 사용해 서버 실행 환경변수를 지정한다. `.env`를 자동 읽지 않으며 실제 값을 Git에 올리지 않는다.
- `application.yml`은 데이터베이스 환경변수를 사용하고, DB 연결의 UTC 세션을 설정하며, JPA schema 자동 생성·수정 대신 `validate`를 지정한다. SQL 자동 초기화는 끈다. MySQL 전용 개발 DB 및 `database/schema.sql` 적용은 별도 작업에서 검증한다.
- 실제 인증 구현 전에는 기본 로그인 계정 자동 생성을 비활성화한다. 현재 업무 API 및 JWT 인증 기능은 존재하지 않으며 배포 가능한 서버가 아니다.
- 이후 MySQL 및 인증 설정이 준비된 로컬 개발 환경에서 `gradlew bootRun`을 실행하고 계약의 `/api/v1/health` 등은 별도 구현·검증한다.
