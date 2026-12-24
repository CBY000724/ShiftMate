-- ShiftMate v0.9.1 / MySQL 8.0.16+ (8.4 recommended)
-- Run only in an EMPTY dedicated development database selected by operator.
-- DDL contains no DROP/DELETE. Configure session timezone UTC; DATETIME stores UTC.
-- Cross-row quotas/ownership/overlap/status transitions enforced in transactional services.
SET time_zone = '+00:00';
SET NAMES utf8mb4;
CREATE TABLE users (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  email VARCHAR(254) NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  role VARCHAR(12) NOT NULL,
  plan VARCHAR(8) NULL,
  name VARCHAR(80) NOT NULL,
  active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  UNIQUE KEY uq_users_email(email),
  CHECK (role IN ('OWNER','STAFF')),
  CHECK ((role='OWNER' AND plan IS NOT NULL AND plan IN ('FREE','PRO')) OR (role='STAFF' AND plan IS NULL))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE refresh_tokens (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT NOT NULL,
  token_hash CHAR(64) NOT NULL,
  expires_at DATETIME(6) NOT NULL,
  revoked_at DATETIME(6) NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  UNIQUE KEY uq_refresh_hash(token_hash),
  FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE stores (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  owner_id BIGINT NOT NULL,
  name VARCHAR(100) NOT NULL,
  address VARCHAR(255) NOT NULL,
  latitude DECIMAL(9,6) NOT NULL,
  longitude DECIMAL(9,6) NOT NULL,
  qr_hash CHAR(64) NULL,
  active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  UNIQUE KEY uq_stores_qr(qr_hash),
  KEY ix_stores_owner(owner_id,active),
  FOREIGN KEY (owner_id) REFERENCES users(id),
  CHECK (latitude BETWEEN -90 AND 90),
  CHECK (longitude BETWEEN -180 AND 180)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE store_members (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  store_id BIGINT NOT NULL,
  user_id BIGINT NOT NULL,
  active BOOLEAN NOT NULL DEFAULT TRUE,
  joined_at DATETIME(6) NOT NULL,
  left_at DATETIME(6) NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  UNIQUE KEY uq_members(store_id,user_id),
  KEY ix_members_active(store_id,active),
  FOREIGN KEY (store_id) REFERENCES stores(id),
  FOREIGN KEY (user_id) REFERENCES users(id),
  CHECK(left_at IS NULL OR left_at >= joined_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE invitations (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  store_id BIGINT NOT NULL,
  code_hash CHAR(64) NOT NULL,
  expires_at DATETIME(6) NOT NULL,
  used_at DATETIME(6) NULL,
  used_by BIGINT NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  UNIQUE KEY uq_invite_hash(code_hash),
  FOREIGN KEY (store_id) REFERENCES stores(id),
  FOREIGN KEY (used_by) REFERENCES users(id),
  CHECK ((used_at IS NULL AND used_by IS NULL) OR (used_at IS NOT NULL AND used_by IS NOT NULL))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE shifts (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  store_id BIGINT NOT NULL,
  name VARCHAR(60) NOT NULL,
  start_time TIME NOT NULL,
  end_time TIME NOT NULL,
  break_minutes INT NOT NULL DEFAULT 0,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  FOREIGN KEY (store_id) REFERENCES stores(id),
  UNIQUE KEY uq_shift_name(store_id,name),
  CHECK (break_minutes>=0 AND break_minutes<1440)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE staff_contracts (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  member_id BIGINT NOT NULL,
  valid_from DATE NOT NULL,
  valid_to DATE NULL,
  hourly_rate DECIMAL(12,2) NOT NULL,
  policy_code VARCHAR(30) NOT NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  FOREIGN KEY (member_id) REFERENCES store_members(id),
  UNIQUE KEY uq_contract_from(member_id,valid_from),
  CHECK (valid_to IS NULL OR valid_to>=valid_from),
  CHECK (hourly_rate>=0),
  CHECK (policy_code IN ('DEMO_BASIC','DEMO_NIGHT','DEMO_CUSTOM'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE work_schedules (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  member_id BIGINT NOT NULL,
  shift_id BIGINT NOT NULL,
  start_at DATETIME(6) NOT NULL,
  end_at DATETIME(6) NOT NULL,
  break_start DATETIME(6) NULL,
  break_end DATETIME(6) NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  FOREIGN KEY (member_id) REFERENCES store_members(id),
  FOREIGN KEY (shift_id) REFERENCES shifts(id),
  UNIQUE KEY uq_schedule_start(member_id,start_at),
  CHECK (end_at>start_at),
  CHECK ((break_start IS NULL AND break_end IS NULL) OR
    (break_start IS NOT NULL AND break_end IS NOT NULL AND break_start>=start_at AND break_end<=end_at AND break_end>break_start))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE payrolls (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  member_id BIGINT NOT NULL,
  pay_month CHAR(7) NOT NULL,
  status VARCHAR(16) NOT NULL DEFAULT 'DRAFT',
  policy_version VARCHAR(30) NOT NULL,
  source_hash CHAR(64) NOT NULL,
  gross DECIMAL(14,2) NOT NULL DEFAULT 0,
  deduction DECIMAL(14,2) NOT NULL DEFAULT 0,
  net DECIMAL(14,2) NOT NULL DEFAULT 0,
  excluded_count INT NOT NULL DEFAULT 0,
  confirmed_at DATETIME(6) NULL,
  paid_at DATETIME(6) NULL,
  payment_memo VARCHAR(500) NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  UNIQUE KEY uq_payroll_month(member_id,pay_month),
  FOREIGN KEY (member_id) REFERENCES store_members(id),
  CHECK (status IN ('DRAFT','CONFIRMED','PAID')),
  CHECK (gross>=0 AND deduction>=0 AND net>=0 AND net=gross-deduction),
  CHECK (excluded_count>=0),
  CHECK ((status='DRAFT' AND confirmed_at IS NULL AND paid_at IS NULL) OR
         (status='CONFIRMED' AND confirmed_at IS NOT NULL AND paid_at IS NULL) OR
         (status='PAID' AND confirmed_at IS NOT NULL AND paid_at IS NOT NULL AND paid_at>=confirmed_at))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE attendances (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  schedule_id BIGINT NOT NULL,
  check_in_at DATETIME(6) NULL,
  check_out_at DATETIME(6) NULL,
  lifecycle VARCHAR(16) NOT NULL DEFAULT 'SCHEDULED',
  review_status VARCHAR(16) NOT NULL DEFAULT 'PENDING',
  late BOOLEAN NOT NULL DEFAULT FALSE,
  early_leave BOOLEAN NOT NULL DEFAULT FALSE,
  locked_payroll_id BIGINT NULL,
  reviewed_by BIGINT NULL,
  reviewed_at DATETIME(6) NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  UNIQUE KEY uq_attendance_schedule(schedule_id),
  FOREIGN KEY (schedule_id) REFERENCES work_schedules(id),
  FOREIGN KEY (locked_payroll_id) REFERENCES payrolls(id),
  FOREIGN KEY (reviewed_by) REFERENCES users(id),
  CHECK (lifecycle IN ('SCHEDULED','WORKING','COMPLETED','ABSENT')),
  CHECK (review_status IN ('PENDING','APPROVED','REJECTED')),
  CHECK ((lifecycle IN ('SCHEDULED','ABSENT') AND check_in_at IS NULL AND check_out_at IS NULL) OR
         (lifecycle='WORKING' AND check_in_at IS NOT NULL AND check_out_at IS NULL) OR
         (lifecycle='COMPLETED' AND check_in_at IS NOT NULL AND check_out_at IS NOT NULL AND check_out_at>check_in_at)),
  CHECK (review_status='PENDING' OR (reviewed_by IS NOT NULL AND reviewed_at IS NOT NULL))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE attendance_corrections (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  attendance_id BIGINT NOT NULL,
  requested_by BIGINT NOT NULL,
  reason VARCHAR(500) NOT NULL,
  proposed_in DATETIME(6) NULL,
  proposed_out DATETIME(6) NULL,
  previous_review_status VARCHAR(16) NOT NULL,
  status VARCHAR(16) NOT NULL DEFAULT 'PENDING',
  decided_by BIGINT NULL,
  decided_at DATETIME(6) NULL,
  decision_note VARCHAR(500) NULL,
  pending_key BIGINT GENERATED ALWAYS AS (CASE WHEN status='PENDING' THEN attendance_id ELSE NULL END) STORED,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  UNIQUE KEY uq_pending_correction(pending_key),
  FOREIGN KEY (attendance_id) REFERENCES attendances(id),
  FOREIGN KEY (requested_by) REFERENCES users(id),
  FOREIGN KEY (decided_by) REFERENCES users(id),
  CHECK (CHAR_LENGTH(TRIM(reason))>0),
  CHECK (proposed_in IS NOT NULL OR proposed_out IS NOT NULL),
  CHECK (proposed_in IS NULL OR proposed_out IS NULL OR proposed_out>proposed_in),
  CHECK (status IN ('PENDING','APPROVED','REJECTED')),
  CHECK (previous_review_status IN ('PENDING','APPROVED','REJECTED')),
  CHECK ((status='PENDING' AND decided_by IS NULL AND decided_at IS NULL) OR (status<>'PENDING' AND decided_by IS NOT NULL AND decided_at IS NOT NULL))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE feedbacks (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  store_id BIGINT NOT NULL,
  author_id BIGINT NOT NULL,
  category VARCHAR(30) NOT NULL,
  urgency VARCHAR(12) NOT NULL,
  title VARCHAR(100) NOT NULL,
  body TEXT NOT NULL,
  status VARCHAR(16) NOT NULL DEFAULT 'RECEIVED',
  unconfirmed_alert BOOLEAN NOT NULL DEFAULT FALSE,
  reviewed_at DATETIME(6) NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  FOREIGN KEY (store_id) REFERENCES stores(id),
  FOREIGN KEY (author_id) REFERENCES users(id),
  KEY ix_feedback_alert(status,urgency,created_at),
  CHECK (category IN ('SUPPLY','FACILITY','WORK','REFUND','DAMAGE','SERVICE','OTHER')),
  CHECK (urgency IN ('NORMAL','URGENT')),
  CHECK (status IN ('RECEIVED','IN_REVIEW','RESOLVED')),
  CHECK (CHAR_LENGTH(TRIM(title))>0 AND CHAR_LENGTH(TRIM(body))>0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE feedback_attachments (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  feedback_id BIGINT NOT NULL,
  object_key VARCHAR(255) NOT NULL,
  mime VARCHAR(80) NOT NULL,
  size_bytes BIGINT NOT NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  FOREIGN KEY (feedback_id) REFERENCES feedbacks(id),
  UNIQUE KEY uq_object_key(object_key),
  CHECK (mime IN ('image/jpeg','image/png')),
  CHECK (size_bytes BETWEEN 1 AND 5242880)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE feedback_comments (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  feedback_id BIGINT NOT NULL,
  author_id BIGINT NOT NULL,
  body TEXT NOT NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  FOREIGN KEY (feedback_id) REFERENCES feedbacks(id),
  FOREIGN KEY (author_id) REFERENCES users(id),
  CHECK (CHAR_LENGTH(TRIM(body))>0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE notifications (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  feedback_id BIGINT NOT NULL,
  recipient_id BIGINT NOT NULL,
  event_type VARCHAR(30) NOT NULL,
  read_at DATETIME(6) NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  FOREIGN KEY (feedback_id) REFERENCES feedbacks(id),
  FOREIGN KEY (recipient_id) REFERENCES users(id),
  UNIQUE KEY uq_feedback_notification(event_type,feedback_id,recipient_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE payroll_items (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  payroll_id BIGINT NOT NULL,
  attendance_id BIGINT NULL,
  type VARCHAR(20) NOT NULL,
  minutes INT NOT NULL DEFAULT 0,
  rate DECIMAL(12,2) NOT NULL DEFAULT 0,
  amount DECIMAL(14,2) NOT NULL,
  basis_json JSON NOT NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  FOREIGN KEY (payroll_id) REFERENCES payrolls(id),
  FOREIGN KEY (attendance_id) REFERENCES attendances(id),
  CHECK (type IN ('BASE','NIGHT','WEEKLY','DEDUCTION')),
  CHECK (minutes>=0 AND rate>=0 AND amount>=0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE audit_logs (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  actor_id BIGINT NULL,
  store_id BIGINT NULL,
  event_type VARCHAR(40) NOT NULL,
  target_type VARCHAR(40) NOT NULL,
  target_id BIGINT NOT NULL,
  detail_json JSON NOT NULL,
  created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  FOREIGN KEY (actor_id) REFERENCES users(id),
  FOREIGN KEY (store_id) REFERENCES stores(id),
  KEY ix_audit_target(target_type,target_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
