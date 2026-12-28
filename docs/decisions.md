# 설계 결정 및 승인 대기 목록
PDF v0.9의 업무 의도를 유지하되 구현 가능성을 위해 상세화한 제안이다. 팀 검토 후 승인자·일시를 기록해야 한다.

| ID | 제안 내용 | 이유/영향 | 상태 |
| --- | --- | --- | --- |
| DEC-01 | Java 21 LTS (개발·빌드·테스트·실행), Spring Boot 3.5 계열 JPA, MySQL 8.0.16+/8.4 | 사용자 요청에 따른 Java 17 → 21 기준 변경; CHECK 제약, JPA 일원화; 패치 버전 팀 결정 | PENDING |
| DEC-02 | KST 일정 시작일 기준 정산 월, 자정 교차 근무 전부 시작 월에 귀속; 주휴는 주 종료일 월 | 단일 출결 잠금 모델. 실제 급여 정책 아님 | PENDING |
| DEC-03 | QR 매장 고정 무작위 토큰, 재발급 시 이전 해시 폐기. GPS 서버 Haversine | MVP; 위치 위조 완전 방지 아님 | PENDING |
| DEC-04 | 초대 일회용 24시간, 활성 직원만 한도; 퇴사는 비활성. PRO→FREE 한도 초과 시 변경 거부 | 등록 원자성; 요금 변경은 MVP 운영 설정 | PENDING |
| DEC-05 | 근무표와 attendance SCHEDULED 동시 생성; review 상태 분리; 정정 요청 중 집계 제외 | 출퇴근·정정·급여 상태 해석 확정 | PENDING |
| DEC-06 | store_members 행 먼저 잠금하는 공통 직렬화 규칙; 다음 payroll→attendance→correction | PDF의 세부 잠금 순서를 보완; 교착 위험 감소 | PENDING |
| DEC-07 | 교육용 정책 vdemo-1, 휴게 구간 겹침 차감, 분 단위 절사, 금액 원 단위 HALF_UP, 주휴 시연 규칙 | 실제 법정 수당·세무 확인 필요 | PENDING |
| DEC-08 | access 15분/refresh 7일, multipart JPEG/PNG 최대 5MB, 비공개 다운로드 | 보안·파일 정책 | PENDING |
| DEC-09 | AWS 또는 Render, 운영 DB/파일 보존 정책 팀 선택 | 미배포; 시연은 로컬 대체 | PENDING |
| DEC-10 | API 그룹 번호는 PDF 유지, 세부 HTTP 작업은 operationId 분리, 인증/응답 상세 확정 | 계약의 모호성 해소 | PENDING |
| DEC-11 | 급여 가정산은 승인 출결만 포함, 미승인 건은 제외 수 표시; 스냅샷 변경 시 409 | 확정 후 임의 수정/재정산 금지 | PENDING |
| DEC-12 | 급여 확정 후 분쟁 정정은 MVP 제외, 별도 승인된 후속 정산 제도 필요 | 원본 불변을 지키며 실제 운영 오류에 대한 위험 명시 | PENDING |
| DEC-13 | 도메인 중심 백엔드 패키지 및 계층별 책임·명명·생성자 주입·테스트·PR 개발 컨벤션 적용; Lombok 사용 여부는 의존성 리뷰에서 결정 | 4인 협업 및 AI 코드 일관성 확보; REQ/API/DB/TC 계약 변경 없음 | PENDING |

| DEC-14 | AI 작업 범위, 권한 등급(L1/L2/L3), 작업 중단 기준, 하위 AGENTS 및 검증·Git·승인 이력 규칙 | AI의 계약 임의 변경 방지 및 4인 협업 통제; REQ/BR/API/DB/TC 계약 변경 없음 | PENDING |

승인 서식: DEC-ID | 승인/수정 | 결정 근거 | 승인자 | 승인일 | 영향을 받는 REQ/API/DB/TC.
