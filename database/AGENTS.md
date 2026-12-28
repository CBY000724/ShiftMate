# Database — DB 계약 및 데이터 보호

루트 AGENTS.md 전부 적용. schema.sql은 DDL 정본, seed.sql은 가상 fixture. MySQL 버전은 DEC-01 기준안.
- 테이블/컬럼/자료형/기본값/PK/FK/UNIQUE/CHECK/인덱스 변경 및 migration 도입은 L2 및 CR. 승인 전 schema.sql을 임의 변경하지 않는다.
- DDL 변경 시 영향 entity/repository/API/REQ/TC, 기존 데이터 호환성, 롤백 및 백업 계획을 검토한다. JPA 자동 DDL로 정본 우회 금지.
- UTC DATETIME(6), 금액 DECIMAL(14,2), snake_case, 기존 FK 및 유일성 제약을 보존. active 한도·출결·정정·급여·알림의 DB 불변조건을 임의 완화하지 않는다.
- 업무별 트랜잭션과 row lock은 business-rules.md 및 DEC-06을 따른다. 병렬 시험은 분리 DB 연결에서 실행한다.
- SQL 실행 전 대상 DB가 전용 테스트/개발용인지 확인. 기존 데이터 있는 DB 및 운영 환경에서 schema/seed 실행, DROP/TRUNCATE/무조건 DELETE, 실데이터·실제 비밀번호 저장 금지. 필요한 파괴적 테스트는 승인된 격리 fixture에서만 수행한다.
- 정적 DDL 검사와 실제 MySQL 적용, 제약 위반, 원자성/롤백/병렬 시험을 구분하여 증거를 기록한다.
