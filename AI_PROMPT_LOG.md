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
