# AI 활용 및 역검증 일지
현재 실제 구현·실행 이력 없음. 이 표의 한 행은 프롬프트/작업 단위, 코드 생성 후 실제 verification을 별도 기록.
| LOG | 시간 | AI/도구 | SPEC version | REQ | Prompt/응답 요약 | 파일·PR | 사람이 변경한 내용 | 테스트 명령/결과 | 리뷰어 |
|---|---|---|---|---|---|---|---|---|---|
| LOG-___ | | | | | | | | NOT_RUN | |
| LOG-001 | 2026-12-24 (KST) | ChatGPT | v0.9.1 | 공통 설계 규칙 (DEC-13) | 도메인별 패키지·계층·명명·주입·테스트 규칙 명문화 | AGENTS.md, SPEC.md, README.md, docs/architecture.md, docs/decisions.md, docs/development-conventions.md | 사용자 요청 반영; 팀 검토 PENDING | PowerShell Test-Path, Get-Content 및 Select-String 문서 확인 PASS(6개 파일); 애플리케이션/TC NOT_RUN | PENDING |

## PR 체크
- [ ] REQ/TC 링크
- [ ] API/DB 계약과 실제 구현 일치
- [ ] 도메인 패키지·계층 책임·생성자 주입·의존 방향 및 명명 규칙 확인 (docs/development-conventions.md)
- [ ] 본인/매장 권한·오류·rollback
- [ ] 우연한 성공 아닌 경계/동시성 검사
- [ ] 로그/스크린샷 증빙 및 잔여 결함
- [ ] CR/DEC 승인 기록

| LOG-20261228-JAVA21-SYNC | 2026-12-28 (KST) | ChatGPT / GitHub | v0.9.1 | 공통 개발 환경 (DEC-01/13/14; P1~P4, REQ-101~405; API/TC 계약 변경 없음) | 사용자 요청 및 동기화 작업 허가에 따라 main의 Java 21 표기 정합성 수정안을 별도 브랜치로 준비하고 develop → 기능 브랜치 동기화 PR #1~#4 생성 | README.md, SPEC.md, docs/architecture.md, docs/decisions.md, AI_PROMPT_LOG.md (main 문서 PR 범위); 기능 PR은 develop 기존 38개 파일 | 팀 리뷰 PENDING; 승인되지 않은 DEC 상태 및 과거 검증 기록 유지; 직접 main 변경·병합 없음 | git status --short: 변경 없음; git grep 및 GitHub compare (main/기능 브랜치 4커밋 이전, 독립 커밋 없음) PASS; develop toolchain/release/daemon 21 확인 PASS; 문서 수정안 4개 행 대조 PASS; 앱 테스트/업무 TC/DB/배포 NOT_RUN | PENDING |
