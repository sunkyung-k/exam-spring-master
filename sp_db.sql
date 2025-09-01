/*
  1. 적용 방법
  sp_db.sql 파일로 저장

  2. MariaDB 접속 or 터미널
  mysql -u root -p

  3. 적용
  source sp_db.sql;
*/

-- 데이터베이스 생성
DROP DATABASE IF EXISTS sp_db;
CREATE DATABASE sp_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE sp_db;

-- 사용자 테이블
CREATE TABLE users (
    user_id   VARCHAR(20) NOT NULL COMMENT '사용자아이디',
    user_name VARCHAR(50) NOT NULL COMMENT '이름',
    passwd    VARCHAR(100) NOT NULL COMMENT '비밀번호',
    birth     DATE DEFAULT NULL COMMENT '생년월일',
    phone     VARCHAR(20) DEFAULT NULL COMMENT '전화번호',
    email     VARCHAR(100) DEFAULT NULL COMMENT '이메일',
    PRIMARY KEY (user_id)
);

-- 계좌 테이블
CREATE TABLE accounts (
    acc_id      INT AUTO_INCREMENT PRIMARY KEY COMMENT '계좌번호',
    acc_number  VARCHAR(30) NOT NULL COMMENT '계좌번호',
    owner_id    VARCHAR(20) NOT NULL COMMENT '소유자아이디',
    balance     BIGINT DEFAULT 0 COMMENT '잔액',
    create_date DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '개설일',
    update_date DATETIME NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '마지막 수정일',
    use_yn      CHAR(1) NOT NULL DEFAULT 'Y' COMMENT '사용여부',
    CONSTRAINT fk_accounts_user FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

-- 샘플 사용자 데이터
INSERT INTO users (user_id, user_name, passwd, birth, phone, email)
VALUES 
('admin', '관리자', '1234', '1990-01-01', '010-1111-2222', 'admin@test.com');

-- 샘플 계좌 데이터
INSERT INTO accounts (acc_number, owner_id, balance)
VALUES 
('111-222-333', 'admin', 10000),
('444-555-666', 'admin', 20000),
('777-888-999', 'admin', 30000),
('1000-0001', 'admin', 40000),
('1000-0002', 'admin', 50000),
('1000-0003', 'admin', 60000);
