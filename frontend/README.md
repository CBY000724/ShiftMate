# ShiftMate Frontend

점주(OWNER)용 웹 프로젝트의 초기 실행 골격이다. Node.js 24.22.3, npm 11.19.1, React 19.3.1, Vite 8.3.8, JavaScript 및 JSX는 현재 설치 환경과 의존성 후보를 기준으로 지정했으며 **팀 리뷰 PENDING**이다. 최신 버전이라는 의미는 아니다.

## 구조

```text
frontend/
├── src/
│   ├── api/         # 공개 API 주소 설정, 향후 API 호출 모듈
│   ├── auth/        # 향후 인증 상태 및 권한 관리
│   ├── components/  # 향후 재사용 UI 컴포넌트
│   ├── pages/       # 화면 단위 컴포넌트
│   ├── App.jsx
│   ├── main.jsx
│   └── index.css
├── .env.example
├── .nvmrc
├── package-lock.json
├── package.json
├── index.html
└── vite.config.js
```

## 실행

Node.js 24 및 npm을 설치한 뒤 프로젝트 루트에서 실행한다.

```powershell
cd frontend
if (-not (Test-Path .env.local)) { Copy-Item .env.example .env.local }
npm ci
npm run dev
```

Git Bash에서는 `cp .env.example .env.local`을 사용한다. 기존 `.env.local`에 개인 설정이 있으면 덮어쓰지 않는다. 브라우저에서 `http://localhost:5173`에 접속한다. 포트가 사용 중이면 다른 포트로 자동 이동하지 않고 오류를 표시한다.

```bash
npm run build
npm run preview
```

`VITE_API_BASE_URL=http://localhost:8080/api/v1`은 공개 API 주소만 지정한다. Vite의 공개 환경변수에 DB 비밀번호, JWT 서명 시크릿 등의 서버 비밀값을 넣지 않는다. 인증, API 호출, 업무 화면, 라우팅, 실제 서버 연동 및 CORS 검증은 각 담당 요구사항 구현 시 진행한다. 현재 초기 화면은 실제 업무 기능이 아니다.

## 초기 검증 기록 (2026-12-24 KST)

- Node.js 24.22.3 / npm 11.19.1에서 사용자 npm 캐시의 사본을 임시 캐시로 사용한 `npm install --offline --cache $cache --no-audit --no-fund` PASS, `package-lock.json` v3 생성 및 직접 의존성 버전 대조 PASS.
- `npm run build` PASS (Vite 8.3.8, `dist/index.html` 및 JS/CSS 산출). `npm ls --depth=0` PASS.
- Vite 개발 서버를 `127.0.0.1:5173`에서 실행하여 `/` 및 `/src/main.jsx` HTTP 200 확인 후 정지. 실제 브라우저 렌더링, API 통합 및 업무 TC는 NOT_RUN.
- `node --check src/api/config.js` PASS. `.env.local`, `node_modules`, `dist`는 Git 제외, `.env.example` 및 lockfile은 포함. 일반 환경의 `npm ci` 재현 및 의존성 보안 감사 미검증.
