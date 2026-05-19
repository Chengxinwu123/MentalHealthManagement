# 心理健康管理系统 - 使用说明

## 项目结构

```
MentalHealthManagement/
├── src/main/java/com/mental/
│   ├── controller/          # 控制器层
│   │   ├── UserController.java    # 用户登录注册
│   │   └── AdminController.java   # 管理员后台
│   ├── entity/              # 实体类
│   │   └── User.java              # 用户实体
│   ├── mapper/              # MyBatis Mapper接口
│   │   └── UserMapper.java        # 用户Mapper
│   ├── service/             # 服务层
│   │   ├── UserService.java       # 用户服务接口
│   │   └── impl/UserServiceImpl.java  # 用户服务实现
│   └── util/                # 工具类
│       └── PasswordUtil.java      # 密码加密工具
├── src/main/resources/
│   ├── applicationContext.xml     # Spring配置
│   ├── spring-mvc.xml            # Spring MVC配置
│   ├── mybatis-config.xml        # MyBatis配置
│   ├── db.properties             # 数据库配置
│   ├── mapper/UserMapper.xml     # MyBatis映射文件
│   └── init-admin.sql            # 初始化管理员脚本
└── src/main/webapp/
    ├── index.jsp                  # 首页
    └── WEB-INF/
        ├── web.xml               # Web配置
        └── views/
            ├── user/
            │   ├── login.jsp     # 登录页面
            │   └── register.jsp  # 注册页面
            └── admin/
                └── index.jsp     # 管理员首页
```

## 使用步骤

### 1. 数据库配置

1. 修改 `src/main/resources/db.properties` 中的数据库连接信息
2. 执行 `mental_health_management.sql` 创建数据库和表
3. 执行 `init-admin.sql` 初始化管理员账户

### 2. 管理员账户

- 手机号: 13800000000
- 密码: admin123

### 3. 运行项目

1. 使用Maven编译: `mvn clean compile`
2. 部署到Tomcat服务器
3. 访问: `http://localhost:8080/MentalHealthManagement/`

## 功能说明

### 用户功能
- **注册**: 学生用户可以通过手机号注册
- **登录**: 学生和管理员都可以登录
- **退出**: 退出登录

### 管理员功能
- 管理员只能通过数据库直接创建
- 管理员登录后跳转到管理后台

## 技术栈

- Spring MVC 5.3.23
- MyBatis Plus 3.5.2
- MySQL 8.0
- Druid连接池
- BCrypt密码加密
- JSP + JSTL

## 注意事项

1. 密码使用BCrypt加密存储
2. 管理员账户只能通过数据库创建，不能通过注册页面创建
3. 数据库字符集为utf8mb4