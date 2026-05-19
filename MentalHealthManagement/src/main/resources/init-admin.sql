-- 初始化管理员账户
-- 密码: admin123 (BCrypt加密后)
USE mental_health_management;

-- 删除已存在的管理员（如果有）
DELETE FROM user WHERE phone = '13800000000';

-- 插入管理员账户（密码: admin123）
INSERT INTO user (phone, username, school, nickname, email, password, is_admin)
VALUES ('13800000000', '系统管理员', '系统', 'admin', 'admin@mental.com', '$2a$10$GF2YHL4fG5I/scBW10yK2OUwkzC9h8xrgeT6ScKs5pTrUSW7gpZqG', 1);