-- Run once on a database that was seeded BEFORE real password hashes were added.
-- Fresh databases do not need this: 02_dml.sql already contains the hashes.
--
-- Old seed rows held placeholder text instead of bcrypt hashes, and the login route
-- accepted 'password123' for all of them, including the admin. That bypass is gone,
-- so the demo accounts need real hashes to keep working. Real bcrypt hashes are
-- exactly 60 characters, so accounts with a real password are never touched.
USE placement_analytics;

UPDATE users SET pass_hash = '$2a$10$hgBlM1.e8n/fsNqobEomYeFKI.PtSUNqKB9GepAbReHcL8e79xs.2'
WHERE email = 'recruiter@tcs.com' AND CHAR_LENGTH(pass_hash) <> 60;
UPDATE users SET pass_hash = '$2a$10$z9OZnckELOOO0fM.EwMi8edEETZliLOiKgdqJ5Ws4HYvyorSU3aZK'
WHERE email = 'recruiter@infosys.com' AND CHAR_LENGTH(pass_hash) <> 60;
UPDATE users SET pass_hash = '$2a$10$9Rc5.9ynJ/X7fmR/kYzaEudeURCffChcFY7VHFnzm2V4FjalZlrZe'
WHERE email = 'recruiter@google.com' AND CHAR_LENGTH(pass_hash) <> 60;
UPDATE users SET pass_hash = '$2a$10$wwf41sszWxH3sY2UPklRYuqyffXgcaglZX8A.CemSeXUQq2M0JEBK'
WHERE email = 'alice@pes.edu' AND CHAR_LENGTH(pass_hash) <> 60;
UPDATE users SET pass_hash = '$2a$10$v7ahBLyaVC0cZOgYiMQaG.FNIwRyBf9.tL8EI0T85gCnDee8XpZbW'
WHERE email = 'bob@pes.edu' AND CHAR_LENGTH(pass_hash) <> 60;
UPDATE users SET pass_hash = '$2a$10$MRHMfCi9Hhqt92ntc.FiKePZufxIcNLYGmUfyZ5nodCVn//KrLDrW'
WHERE email = 'carol@pes.edu' AND CHAR_LENGTH(pass_hash) <> 60;
UPDATE users SET pass_hash = '$2a$10$XIiPdEUB0L5jce2B.CiGV.6BUyq/Cycun6g14Bvd71Rszeyd2iQAe'
WHERE email = 'david@pes.edu' AND CHAR_LENGTH(pass_hash) <> 60;
UPDATE users SET pass_hash = '$2a$10$ENVv2GaAH8AYhiLXFR5JNuBRcPT/QLugozFJSI.FlSt8CTuprvSCm'
WHERE email = 'eve@pes.edu' AND CHAR_LENGTH(pass_hash) <> 60;

-- Registration used to accept role = 'admin'. Check that you recognise every admin here.
SELECT user_id, email, created_at FROM users WHERE role = 'admin';
