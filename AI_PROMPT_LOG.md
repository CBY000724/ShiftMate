# AI 활용 및 역검증 일지
현재 실제 구현·실행 이력 없음. 이 표의 한 행은 프롬프트/작업 단위, 코드 생성 후 실제 verification을 별도 기록.
| LOG | 시간 | AI/도구 | SPEC version | REQ | Prompt/응답 요약 | 파일·PR | 사람이 변경한 내용 | 테스트 명령/결과 | 리뷰어 |
|---|---|---|---|---|---|---|---|---|---|
| LOG-___ | | | | | | | | NOT_RUN | |
| LOG-001 | 2026-12-24 (KST) | ChatGPT | v0.9.1 | 공통 설계 규칙 (DEC-13) | 도메인별 패키지·계층·명명·주입·테스트 규칙 명문화 | AGENTS.md, SPEC.md, README.md, docs/architecture.md, docs/decisions.md, docs/development-conventions.md | 사용자 요청 반영; 팀 검토 PENDING | PowerShell Test-Path, Get-Content 및 Select-String 문서 확인 PASS(6개 파일); 애플리케이션/TC NOT_RUN | PENDING |
| LOG-002 | 2026-12-24 (KST) | ChatGPT | v0.9.1 | 공통 개발 환경 (관련 REQ-101/301, API-101/102/301, TC-101/301; 기능 구현 아님) | develop의 Git 제외 규칙과 비밀값 없는 환경변수 템플릿, 로컬 설정 안내 작성 | .gitignore, .env.example, README.md, AI_PROMPT_LOG.md | 사용자 브랜치 전환; 설정 이름/실행 바인딩 팀 리뷰 PENDING | git check-ignore --no-index -q: 제외 22건/포함 12건 PASS; 비밀값 공란 3건 PASS; git diff --check PASS; 기존 .idea/.gitignore tracked 확인(추적 해제 미수행); 앱 실행/TC NOT_RUN | PENDING |

## PR 체크
- [ ] REQ/TC 링크
- [ ] API/DB 계약과 실제 구현 일치
- [ ] 도메인 패키지·계층 책임·생성자 주입·의존 방향 및 명명 규칙 확인 (docs/development-conventions.md)
- [ ] 본인/매장 권한·오류·rollback
- [ ] 우연한 성공 아닌 경계/동시성 검사
- [ ] 로그/스크린샷 증빙 및 잔여 결함
- [ ] CR/DEC 승인 기록
