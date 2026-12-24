-- Synthetic fixture; empty dedicated dev DB AFTER schema.sql.
-- All seeded accounts disabled for authentication via password_hash sentinel.
-- Dev-only bootstrap must replace sentinel with BCrypt hash of SHIFTMATE_DEMO_PASSWORD;
-- never hardcode a password or use this fixture in production.
SET time_zone = '+00:00';
START TRANSACTION;
INSERT INTO users(id,email,password_hash,role,plan,name,active) VALUES
(1,'owner-a@example.invalid','DISABLED_FIXTURE','OWNER','FREE','Demo 점주 A',TRUE),
(2,'owner-b@example.invalid','DISABLED_FIXTURE','OWNER','PRO','Demo 점주 B',TRUE),
(3,'staff-a@example.invalid','DISABLED_FIXTURE','STAFF',NULL,'Demo 직원 A',TRUE),
(4,'staff-b@example.invalid','DISABLED_FIXTURE','STAFF',NULL,'Demo 직원 B',TRUE),
(5,'staff-c@example.invalid','DISABLED_FIXTURE','STAFF',NULL,'Demo 직원 C',TRUE);
INSERT INTO stores(id,owner_id,name,address,latitude,longitude,qr_hash) VALUES
(1,1,'가상 매장 A','시연용 좌표',37.500000,126.700000,'c46b709fd4fae6cbe5d6b6ad27c79f2d596d24931e28186908f62a3550051191'),
(2,2,'가상 매장 B','시연용 좌표',37.600000,126.800000,'2872ad9fc5a2d4d21a75dbb16446bb50df658b499066383c6c60ceb5c28b2fcd');
INSERT INTO store_members(id,store_id,user_id,joined_at) VALUES
(1,1,3,'2027-01-01 00:00:00'),(2,1,4,'2027-01-01 00:00:00'),(3,2,5,'2027-01-01 00:00:00');
INSERT INTO shifts(id,store_id,name,start_time,end_time,break_minutes) VALUES
(1,1,'오픈','09:00:00','15:00:00',0),(2,1,'야간','18:00:00','00:00:00',0),(3,2,'미들','10:00:00','16:00:00',0);
INSERT INTO staff_contracts(id,member_id,valid_from,valid_to,hourly_rate,policy_code) VALUES
(1,1,'2027-01-01',NULL,12000,'DEMO_NIGHT'),(2,2,'2027-01-01',NULL,11000,'DEMO_BASIC'),(3,3,'2027-01-01',NULL,12000,'DEMO_BASIC');
-- 2027-01-04 18:00~24:00 KST is 09:00~15:00 UTC; night hours 22:00~24:00.
INSERT INTO work_schedules(id,member_id,shift_id,start_at,end_at) VALUES
(1,1,2,'2027-01-04 09:00:00','2027-01-04 15:00:00'),
(2,1,1,'2027-01-05 00:00:00','2027-01-05 06:00:00'),
(3,2,1,'2027-01-05 00:00:00','2027-01-05 06:00:00'),
(4,3,3,'2027-01-06 01:00:00','2027-01-06 07:00:00');
INSERT INTO attendances(id,schedule_id,check_in_at,check_out_at,lifecycle,review_status,reviewed_by,reviewed_at) VALUES
(1,1,'2027-01-04 09:00:00','2027-01-04 15:00:00','COMPLETED','APPROVED',1,'2027-01-04 16:00:00'),
(2,2,'2027-01-05 00:00:00','2027-01-05 06:00:00','COMPLETED','PENDING',NULL,NULL),
(3,3,NULL,NULL,'SCHEDULED','PENDING',NULL,NULL),
(4,4,NULL,NULL,'SCHEDULED','PENDING',NULL,NULL);
INSERT INTO feedbacks(id,store_id,author_id,category,urgency,title,body,status,created_at) VALUES
(1,1,3,'FACILITY','URGENT','가상 장비 오류','시연용 제보','RECEIVED','2027-01-05 00:00:00');
COMMIT;
-- QR raw values are intentionally DEV-only fixture strings: shiftmate-fixture-qr-a/b.
-- Tests inject a fixed Clock; do not use these timestamps as live work schedule.
