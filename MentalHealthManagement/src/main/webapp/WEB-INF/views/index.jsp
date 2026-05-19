<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>心理健康管理系统</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f0f2f5; min-height: 100vh; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 0 40px; display: flex; justify-content: space-between; align-items: center; height: 64px; box-shadow: 0 2px 8px rgba(0,0,0,0.15); position: sticky; top: 0; z-index: 100; }
        .header h1 { color: white; font-size: 22px; }
        .header-right { display: flex; align-items: center; gap: 20px; }
        .nav-links a { color: rgba(255,255,255,0.85); text-decoration: none; padding: 8px 16px; border-radius: 4px; transition: all 0.3s; font-size: 15px; }
        .nav-links a:hover { background: rgba(255,255,255,0.2); color: white; }
        .avatar-wrap { position: relative; cursor: pointer; padding-bottom: 15px; }
        .avatar-img { width: 40px; height: 40px; border-radius: 50%; border: 2px solid rgba(255,255,255,0.6); object-fit: cover; background: #fff; }
        .avatar-default { width: 40px; height: 40px; border-radius: 50%; border: 2px solid rgba(255,255,255,0.6); background: rgba(255,255,255,0.3); display: flex; align-items: center; justify-content: center; color: white; font-size: 18px; font-weight: bold; }
        .dropdown { display: none; position: absolute; right: 0; top: 55px; background: white; border-radius: 8px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); min-width: 160px; z-index: 200; }
        .avatar-wrap:hover .dropdown { display: block; }
        .dropdown a { display: block; padding: 12px 20px; color: #333; text-decoration: none; font-size: 14px; transition: background 0.2s; white-space: nowrap; }
        .dropdown a:hover { background: #f5f5f5; color: #667eea; }
        .dropdown .divider { height: 1px; background: #eee; }
        .container { max-width: 1200px; margin: 30px auto; padding: 0 20px; }
        .section { margin-bottom: 40px; }
        .section-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .section-header h2 { font-size: 22px; color: #333; border-left: 4px solid #667eea; padding-left: 12px; }
        .section-header a { color: #667eea; text-decoration: none; font-size: 14px; }
        .section-header a:hover { text-decoration: underline; }
        .card-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 20px; }
        .card { background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.06); transition: transform 0.3s, box-shadow 0.3s; cursor: pointer; }
        .card:hover { transform: translateY(-4px); box-shadow: 0 8px 24px rgba(0,0,0,0.12); }
        .card-img { width: 100%; height: 160px; object-fit: cover; background: #e8e8e8; }
        .card-body { padding: 16px; }
        .card-body h3 { font-size: 16px; color: #333; margin-bottom: 8px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
        .card-body p { font-size: 13px; color: #999; line-height: 1.6; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
        .expert-card { display: flex; align-items: center; padding: 20px; }
        .expert-avatar { width: 70px; height: 70px; border-radius: 50%; object-fit: cover; margin-right: 16px; background: #e8e8e8; flex-shrink: 0; }
        .expert-info { flex: 1; }
        .expert-info h3 { font-size: 16px; color: #333; margin-bottom: 4px; }
        .expert-info .title { font-size: 13px; color: #667eea; margin-bottom: 6px; }
        .expert-info p { font-size: 13px; color: #999; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
        .test-banner { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 12px; padding: 40px; color: white; display: flex; align-items: center; justify-content: space-between; }
        .test-banner h2 { font-size: 26px; margin-bottom: 10px; }
        .test-banner p { font-size: 15px; opacity: 0.9; margin-bottom: 20px; }
        .btn { display: inline-block; padding: 10px 28px; border-radius: 6px; text-decoration: none; font-size: 15px; transition: all 0.3s; border: none; cursor: pointer; }
        .btn-white { background: white; color: #667eea; }
        .btn-white:hover { background: #f0f0f0; }
        .btn-outline-white { border: 2px solid white; color: white; background: transparent; }
        .btn-outline-white:hover { background: white; color: #667eea; }
        .empty-tip { text-align: center; padding: 40px; color: #999; }
        .welcome-banner { background: white; border-radius: 12px; padding: 30px 40px; margin-bottom: 30px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .welcome-banner h2 { color: #333; font-size: 20px; margin-bottom: 6px; }
        .welcome-banner p { color: #999; font-size: 14px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>心理健康管理系统</h1>
        <div class="header-right">
            <div class="nav-links">
                <a href="${pageContext.request.contextPath}/index">首页</a>
                <a href="${pageContext.request.contextPath}/article/list">心理文章</a>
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
                    <a href="${pageContext.request.contextPath}/user/login" class="btn btn-outline-white" style="margin-left:10px;">登录</a>
                    <a href="${pageContext.request.contextPath}/user/register" class="btn btn-white">注册</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    <div class="container">
        <c:if test="${currentUser != null}">
            <div class="welcome-banner">
                <h2>欢迎回来，${currentUser.nickname != null && currentUser.nickname != '' ? currentUser.nickname : currentUser.username}</h2>
                <p>关注心理健康，拥抱美好生活。今天也要保持好心情哦~</p>
            </div>
        </c:if>

        <div class="section">
            <div class="section-header">
                <h2>心理文章</h2>
                <a href="${pageContext.request.contextPath}/article/list">查看全部 &gt;</a>
            </div>
            <c:choose>
                <c:when test="${not empty articles}">
                    <div class="card-grid">
                        <c:forEach items="${articles}" var="article" begin="0" end="2">
                            <div class="card" onclick="location.href='${pageContext.request.contextPath}/article/detail/${article.id}'">
                                <c:choose>
                                    <c:when test="${article.articleImg != null && article.articleImg != ''}">
                                        <img src="${pageContext.request.contextPath}${article.articleImg}" class="card-img" alt="">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="card-img" style="display:flex;align-items:center;justify-content:center;color:#ccc;font-size:48px;">&#128214;</div>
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

        <div class="section">
            <div class="section-header">
                <h2>心理专家</h2>
                <a href="${pageContext.request.contextPath}/expert/list">查看全部 &gt;</a>
            </div>
            <c:choose>
                <c:when test="${not empty experts}">
                    <div class="card-grid">
                        <c:forEach items="${experts}" var="expert" begin="0" end="2">
                            <div class="card" onclick="location.href='${pageContext.request.contextPath}/expert/detail/${expert.id}'">
                                <div class="expert-card">
                                    <c:choose>
                                        <c:when test="${expert.expertAvatar != null && expert.expertAvatar != ''}">
                                            <img src="${pageContext.request.contextPath}${expert.expertAvatar}" class="expert-avatar" alt="">
                                        </c:when>
                                        <c:otherwise>
                                            <div class="expert-avatar" style="display:flex;align-items:center;justify-content:center;color:#fff;font-size:24px;background:#667eea;">&#128104;&#8205;&#9877;&#65039;</div>
                                        </c:otherwise>
                                    </c:choose>
                                    <div class="expert-info">
                                        <h3>${expert.expertName}</h3>
                                        <div class="title">${expert.expertTitle}</div>
                                        <p>${expert.expertField}</p>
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

        <div class="section">
            <div class="test-banner">
                <div>
                    <h2>心理健康测试</h2>
                    <p>通过专业测试了解自己的心理健康状况，获取个性化建议</p>
                    <a href="${pageContext.request.contextPath}/test/start" class="btn btn-white">开始测试</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>