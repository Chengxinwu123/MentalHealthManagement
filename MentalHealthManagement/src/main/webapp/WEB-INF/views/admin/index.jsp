<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>管理后台 - 心理健康管理系统</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f0f2f5; min-height: 100vh; display: flex; }
        .sidebar { width: 240px; background: linear-gradient(180deg, #2c3e50 0%, #34495e 100%); min-height: 100vh; position: fixed; left: 0; top: 0; z-index: 100; }
        .sidebar-header { padding: 24px 20px; text-align: center; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .sidebar-header h2 { color: white; font-size: 18px; }
        .sidebar-header p { color: rgba(255,255,255,0.6); font-size: 13px; margin-top: 4px; }
        .nav-menu { padding: 16px 0; }
        .nav-item { display: block; padding: 14px 24px; color: rgba(255,255,255,0.7); text-decoration: none; font-size: 14px; transition: all 0.3s; border-left: 3px solid transparent; }
        .nav-item:hover, .nav-item.active { background: rgba(255,255,255,0.1); color: white; border-left-color: #667eea; }
        .nav-item span { margin-right: 10px; }
        .main { margin-left: 240px; flex: 1; min-height: 100vh; }
        .topbar { background: white; padding: 0 30px; height: 60px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 1px 4px rgba(0,0,0,0.08); position: sticky; top: 0; z-index: 50; }
        .topbar h3 { font-size: 18px; color: #333; }
        .topbar-right { display: flex; align-items: center; gap: 16px; }
        .topbar-right a { color: #667eea; text-decoration: none; font-size: 14px; }
        .content { padding: 24px; }
        .card { background: white; border-radius: 12px; padding: 30px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .card h3 { font-size: 20px; color: #333; margin-bottom: 24px; }
        .stat-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-bottom: 30px; }
        .stat-card { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 24px; border-radius: 10px; text-align: center; }
        .stat-card h4 { font-size: 14px; opacity: 0.9; margin-bottom: 8px; }
        .stat-card .num { font-size: 32px; font-weight: bold; }
        .menu-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 16px; }
        .menu-card { background: #f9f9f9; padding: 24px; border-radius: 10px; text-align: center; text-decoration: none; transition: all 0.3s; }
        .menu-card:hover { background: #667eea; color: white; transform: translateY(-4px); }
        .menu-card .icon { font-size: 32px; margin-bottom: 10px; }
        .menu-card .title { font-size: 14px; color: #333; }
        .menu-card:hover .title { color: white; }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="sidebar-header">
            <h2>心理健康管理系统</h2>
            <p>管理后台</p>
        </div>
        <div class="nav-menu">
            <a href="${pageContext.request.contextPath}/admin/index" class="nav-item active"><span>&#127968;</span>后台首页</a>
            <a href="${pageContext.request.contextPath}/admin/users" class="nav-item"><span>&#128101;</span>用户管理</a>
            <a href="${pageContext.request.contextPath}/admin/articles" class="nav-item"><span>&#128214;</span>文章管理</a>
            <a href="${pageContext.request.contextPath}/admin/experts" class="nav-item"><span>&#128104;&#8205;&#9877;&#65039;</span>专家管理</a>
            <a href="${pageContext.request.contextPath}/admin/orders" class="nav-item"><span>&#128197;</span>预约管理</a>
            <a href="${pageContext.request.contextPath}/admin/questions" class="nav-item"><span>&#10067;</span>题库管理</a>
            <a href="${pageContext.request.contextPath}/admin/scores" class="nav-item"><span>&#127942;</span>成绩管理</a>
        </div>
    </div>
    <div class="main">
        <div class="topbar">
            <h3>后台首页</h3>
            <div class="topbar-right">
                <a href="${pageContext.request.contextPath}/index">前台首页</a>
                <a href="${pageContext.request.contextPath}/user/logout">退出登录</a>
            </div>
        </div>
        <div class="content">
            <div class="stat-grid">
                <a href="${pageContext.request.contextPath}/admin/users" class="stat-card" style="text-decoration:none;">
                    <h4>学生用户</h4>
                    <div class="num">&#128101;</div>
                </a>
                <a href="${pageContext.request.contextPath}/admin/articles" class="stat-card" style="text-decoration:none;background:linear-gradient(135deg, #f093fb 0%, #f5576c 100%);">
                    <h4>心理文章</h4>
                    <div class="num">&#128214;</div>
                </a>
                <a href="${pageContext.request.contextPath}/admin/experts" class="stat-card" style="text-decoration:none;background:linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);">
                    <h4>心理专家</h4>
                    <div class="num">&#128104;&#8205;&#9877;&#65039;</div>
                </a>
                <a href="${pageContext.request.contextPath}/admin/orders" class="stat-card" style="text-decoration:none;background:linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);">
                    <h4>预约记录</h4>
                    <div class="num">&#128197;</div>
                </a>
            </div>
            <div class="card">
                <h3>功能菜单</h3>
                <div class="menu-grid">
                    <a href="${pageContext.request.contextPath}/admin/users" class="menu-card">
                        <div class="icon">&#128101;</div>
                        <div class="title">用户管理</div>
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/articles" class="menu-card">
                        <div class="icon">&#128214;</div>
                        <div class="title">文章管理</div>
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/experts" class="menu-card">
                        <div class="icon">&#128104;&#8205;&#9877;&#65039;</div>
                        <div class="title">专家管理</div>
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/orders" class="menu-card">
                        <div class="icon">&#128197;</div>
                        <div class="title">预约管理</div>
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/questions" class="menu-card">
                        <div class="icon">&#10067;</div>
                        <div class="title">题库管理</div>
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/scores" class="menu-card">
                        <div class="icon">&#127942;</div>
                        <div class="title">成绩管理</div>
                    </a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>