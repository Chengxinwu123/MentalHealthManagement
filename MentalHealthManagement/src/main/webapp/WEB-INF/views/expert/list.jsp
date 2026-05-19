<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>专家预约 - 心理健康管理系统</title>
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
        .card-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(350px, 1fr)); gap: 24px; }
        .card { background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.06); transition: transform 0.3s, box-shadow 0.3s; cursor: pointer; }
        .card:hover { transform: translateY(-4px); box-shadow: 0 8px 24px rgba(0,0,0,0.12); }
        .card-inner { display: flex; align-items: center; padding: 24px; }
        .card-avatar { width: 80px; height: 80px; border-radius: 50%; object-fit: cover; margin-right: 20px; flex-shrink: 0; background: #667eea; }
        .card-info { flex: 1; }
        .card-info h3 { font-size: 18px; color: #333; margin-bottom: 6px; }
        .card-info .title { font-size: 14px; color: #667eea; margin-bottom: 8px; }
        .card-info .field { font-size: 13px; color: #999; margin-bottom: 4px; }
        .card-info .intro { font-size: 13px; color: #999; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
        .status-tag { display: inline-block; padding: 2px 10px; border-radius: 10px; font-size: 12px; }
        .status-open { background: #e6f7e6; color: #52c41a; }
        .status-closed { background: #fff2e8; color: #fa541c; }
        .empty-tip { text-align: center; padding: 60px; color: #999; font-size: 16px; }
    </style>
</head>
<body>
    <div class="header">
        <h1 onclick="location.href='${pageContext.request.contextPath}/index'">心理健康管理系统</h1>
        <div class="header-right">
            <div class="nav-links">
                <a href="${pageContext.request.contextPath}/index">首页</a>
                <a href="${pageContext.request.contextPath}/article/list">心理文章</a>
                <a href="${pageContext.request.contextPath}/expert/list" class="active">专家预约</a>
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
        <h2 class="page-title">心理专家</h2>
        <c:choose>
            <c:when test="${not empty experts}">
                <div class="card-grid">
                    <c:forEach items="${experts}" var="expert">
                        <div class="card" onclick="location.href='${pageContext.request.contextPath}/expert/detail/${expert.id}'">
                            <div class="card-inner">
                                <c:choose>
                                    <c:when test="${expert.expertAvatar != null && expert.expertAvatar != ''}">
                                        <img src="${pageContext.request.contextPath}${expert.expertAvatar}" class="card-avatar" alt="">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="card-avatar" style="display:flex;align-items:center;justify-content:center;color:#fff;font-size:28px;">&#128104;&#8205;&#9877;&#65039;</div>
                                    </c:otherwise>
                                </c:choose>
                                <div class="card-info">
                                    <h3>${expert.expertName} <span class="status-tag status-open">可预约</span></h3>
                                    <div class="title">${expert.expertTitle}</div>
                                    <div class="field">擅长领域：${expert.expertField}</div>
                                    <div class="intro">${expert.expertIntro}</div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-tip">暂无专家信息</div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>