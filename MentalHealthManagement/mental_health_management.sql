-- 创建数据库
CREATE DATABASE IF NOT EXISTS mental_health_management DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE mental_health_management;

-- 1. 用户表(学生+管理员)
-- 字段：电话、姓名、学校、昵称、邮箱、是否管理员、登录密码
DROP TABLE IF EXISTS user;
CREATE TABLE user (
                      id INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户主键ID',
                      phone VARCHAR(20) NOT NULL UNIQUE COMMENT '联系电话',
                      username VARCHAR(30) NOT NULL COMMENT '真实姓名',
                      school VARCHAR(50) COMMENT '所在学校',
                      nickname VARCHAR(30) COMMENT '用户昵称',
                      email VARCHAR(50) COMMENT '邮箱地址',
                      password VARCHAR(100) NOT NULL COMMENT '登录密码',
                      avatar VARCHAR(255) COMMENT '用户头像路径',
                      is_admin TINYINT DEFAULT 0 COMMENT '是否管理员 0-学生 1-管理员',
                      create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                      update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户信息表';

-- 2. 心理健康文章表
-- 字段：标题、图片、内容
DROP TABLE IF EXISTS mental_article;
CREATE TABLE mental_article (
                                id INT PRIMARY KEY AUTO_INCREMENT COMMENT '文章ID',
                                article_title VARCHAR(100) NOT NULL COMMENT '文章标题',
                                article_img VARCHAR(255) COMMENT '文章封面图片路径',
                                article_content LONGTEXT NOT NULL COMMENT '文章详情内容',
                                publish_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
                                status TINYINT DEFAULT 1 COMMENT '状态 0下架 1正常'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='心理健康文章表';

-- 3. 心理专家信息表
DROP TABLE IF EXISTS mental_expert;
CREATE TABLE mental_expert (
                               id INT PRIMARY KEY AUTO_INCREMENT COMMENT '专家ID',
                               expert_name VARCHAR(30) NOT NULL COMMENT '专家姓名',
                               expert_avatar VARCHAR(255) COMMENT '专家头像',
                               expert_title VARCHAR(50) COMMENT '职称/头衔',
                               expert_intro TEXT COMMENT '专家简介介绍',
                               expert_field VARCHAR(100) COMMENT '擅长领域',
                               expert_phone VARCHAR(20) COMMENT '专家联系电话',
                               status TINYINT DEFAULT 1 COMMENT '是否可预约 0不可 1可预约'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='心理专家介绍表';

-- 4. 专家预约记录表
DROP TABLE IF EXISTS expert_order;
CREATE TABLE expert_order (
                              id INT PRIMARY KEY AUTO_INCREMENT COMMENT '预约ID',
                              user_id INT NOT NULL COMMENT '预约学生用户ID',
                              expert_id INT NOT NULL COMMENT '预约专家ID',
                              order_time DATETIME NOT NULL COMMENT '预约咨询时间',
                              order_reason VARCHAR(200) COMMENT '预约咨询原因',
                              order_status TINYINT DEFAULT 0 COMMENT '预约状态 0待确认 1已同意 2已完成 3已取消',
                              create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
                              FOREIGN KEY (user_id) REFERENCES user(id),
                              FOREIGN KEY (expert_id) REFERENCES mental_expert(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='专家预约记录表';

-- 5. 心理测试题库表
-- 字段：题号、题目内容、选项、正确答案
DROP TABLE IF EXISTS mental_test_question;
CREATE TABLE mental_test_question (
                                      id INT PRIMARY KEY AUTO_INCREMENT COMMENT '题目主键ID',
                                      question_no INT NOT NULL COMMENT '题号',
                                      question_content TEXT NOT NULL COMMENT '题目内容',
                                      option_a VARCHAR(200) COMMENT '选项A',
                                      option_b VARCHAR(200) COMMENT '选项B',
                                      option_c VARCHAR(200) COMMENT '选项C',
                                      option_d VARCHAR(200) COMMENT '选项D',
                                      right_answer CHAR(1) COMMENT '正确答案(A/B/C/D)',
                                      question_score INT DEFAULT 5 COMMENT '每题分值'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='心理测试题目表';

-- 6. 学生考试成绩记录表
-- 字段：做题时间、成绩
DROP TABLE IF EXISTS user_test_score;
CREATE TABLE user_test_score (
                                 id INT PRIMARY KEY AUTO_INCREMENT COMMENT '成绩ID',
                                 user_id INT NOT NULL COMMENT '学生用户ID',
                                 test_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '做题完成时间',
                                 total_score INT NOT NULL COMMENT '考试总成绩',
                                 remark VARCHAR(200) COMMENT '测评评语',
                                 FOREIGN KEY (user_id) REFERENCES user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学生心理测试成绩记录表';