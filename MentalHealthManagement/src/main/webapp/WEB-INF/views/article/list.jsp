<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>心理文章 - 心理健康管理系统</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f0f2f5; min-height: 100vh; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 0 40px; display: flex; justify-content: space-between; align-items: center; height: 64px; box-shadow: 0 2px 8px rgba(0,0,0,0.15); }
        .header h1 { color: white; font-size: 22px; cursor: pointer; }
        .header-right { display: flex; align-items: center; gap: 20px; }
        .nav-links a { color: rgba(255,255,255,0.85); text-decoration: none; padding: 8px 16px; border-radius: 4px; transition: all 0.3s; font-size: 15px; }
        .nav-links a:hover, .nav-links a.active { background: rgba(255,255,255,0.2); color: white; }
        .avatar-wrap { position: relative; cursor: pointer; padding-bottom: 15px; }
        .avatar-img { width: 40px; height: 40px; border-radius: 50%; border: 2px solid rgba(255,255,255,0.6); object-fit: cover; background: #fff; }
        .avatar-default { width: 40px; height: 40px; border-radius: 50%; border: 2px solid rgba(255,255,255,0.6); background: rgba(255,255,255,0.3); display: flex; align-items: center; justify-content: center; color: white; font-size: 18px; font-weight: bold; }
        .dropdown { display: none; position: absolute; right: 0; top: 55px; background: white; border-radius: 8px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); min-width: 160px; z-index: 200; }
        .avatar-wrap:hover .dropdown { display: block; }
        .dropdown a { display: block; padding: 12px 20px; color: #333; text-decoration: none; font-size: 14px; transition: background 0.2s; white-space: nowrap; }
        .dropdown a:hover { background: #f5f5f5; color: #667eea; }
        .dropdown .divider { height: 1px; background: #eee; }
        .container { max-width: 1200px; margin: 30px auto; padding: 0 20px; }
        .page-title { font-size: 28px; color: #333; margin-bottom: 30px; text-align: center; }
        .card-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 24px; }
        .card { background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.06); transition: transform 0.3s, box-shadow 0.3s; cursor: pointer; }
        .card:hover { transform: translateY(-4px); box-shadow: 0 8px 24px rgba(0,0,0,0.12); }
        .card-img { width: 100%; height: 180px; object-fit: cover; background: #e8e8e8; }
        .card-body { padding: 20px; }
        .card-body h3 { font-size: 18px; color: #333; margin-bottom: 10px; }
        .card-body p { font-size: 14px; color: #999; line-height: 1.8; display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden; }
        .card-body .time { font-size: 12px; color: #bbb; margin-top: 12px; }
        .empty-tip { text-align: center; padding: 60px; color: #999; font-size: 16px; }
    </style>
</head>
<body>
    <div class="header">
        <h1 onclick="location.href='${pageContext.request.contextPath}/index'">心理健康管理系统</h1>
        <div class="header-right">
            <div class="nav-links">
                <a href="${pageContext.request.contextPath}/index">首页</a>
                <a href="${pageContext.request.contextPath}/article/list" class="active">心理文章</a>
                <a href="${pageContext.request.contextPath}/expert/list">专家预约</a>
                <a href="${pageContext.request.contextPath}/test/start">心理测试</a>
            </div>
            <c:choose>
                <c:when test="${currentUser != null}">
                    <div class="avatar-wrap">
                        <c:choose>
                            <c:when test="${currentUser.avatar != null && currentUser.avatar != ''}">
                                <img src="${pageContext.request.contextPath}${currentUser.avatar}" class="avatar-img" alt="头像">
                            </c:when>
                            <c:otherwise>
                                <div class="avatar-default">${currentUser.username.substring(0,1)}</div>
                            </c:otherwise>
                        </c:choose>
                        <div class="dropdown">
                            <a href="${pageContext.request.contextPath}/user/profile">个人信息修改</a>
                            <a href="${pageContext.request.contextPath}/user/resetPwd">密码重置</a>
                            <div class="divider"></div>
                            <a href="${pageContext.request.contextPath}/user/myOrders">我的预约</a>
                            <a href="${pageContext.request.contextPath}/user/myScores">我的测试成绩</a>
                            <div class="divider"></div>
                            <a href="${pageContext.request.contextPath}/user/logout">退出登录</a>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/user/login" style="color:white;text-decoration:none;">登录</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    <div class="container">
        <h2 class="page-title">心理文章</h2>
        <c:choose>
            <c:when test="${not empty articles}">
                <div class="card-grid">
                    <c:forEach items="${articles}" var="article">
                        <div class="card" onclick="location.href='${pageContext.request.contextPath}/article/detail/${article.id}'">
                            <c:choose>
                                <c:when test="${article.articleImg != null && article.articleImg != ''}">
                                    <img src="${pageContext.request.contextPath}${article.articleImg}" class="card-img" alt="">
                                </c:when>
                                <c:otherwise>
                                    <div class="card-img" style="display:flex;align-items:center;justify-content:center;color:#ccc;font-size:64px;">&#128214;</div>
                                </c:otherwise>
                            </c:choose>
                            <div class="card-body">
                                <h3>${article.articleTitle}</h3>
                                <p>${article.articleContent}</p>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-tip">暂无文章</div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>