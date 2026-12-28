# Frontend — OWNER React 웹

루트 AGENTS.md 전부 적용. 현재 Vite/React/Node 버전은 package.json, .nvmrc, lockfile 기준. 버전·라이브러리·공통 API 클라이언트 변경은 L2.
- 기존 src/{api,auth,pages,components} 구조 및 docs/screen-spec.md를 따른다. 화면을 담당 REQ/SCR/API에 매핑한다.
- api/openapi.yaml의 경로, camelCase 요청·응답, 오류 코드를 그대로 사용. 공통 API 경로 및 인증 처리 재정의 금지. 204는 body 파싱하지 않는다.
- 공개 API 주소는 VITE_API_BASE_URL. JWT 서명 키, DB 자격증명 등 서버 비밀값을 소스·환경·번들에 넣지 않는다.
- UI의 권한 숨김은 편의 기능이며 서버 인가를 대체하지 않는다. 타 매장 조회, 임의 ownerId, 급여/거리·상태에 대한 독립 판단 금지. 서버 결과를 표시한다.
- 로딩/빈 결과/오류/401·403/409 등 관련 상태 처리. 민감 데이터의 로그 출력 금지. 시연용 mock은 실제 연동/테스트 통과로 주장하지 않는다.
- npm run build 및 실제 동작 확인. npm ci/의존성 설치가 필요한 경우 승인된 lockfile 사용, 임의 upgrade 금지. 빌드 성공과 실제 API 연동 성공을 구분한다.
