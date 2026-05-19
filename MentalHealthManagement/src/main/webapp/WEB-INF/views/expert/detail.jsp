<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${expert.expertName} - 专家详情</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f0f2f5; min-height: 100vh; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 0 40px; display: flex; justify-content: space-between; align-items: center; height: 64px; box-shadow: 0 2px 8px rgba(0,0,0,0.15); }
        .header h1 { color: white; font-size: 22px; cursor: pointer; }
        .header-right { display: flex; align-items: center; gap: 20px; }
        .nav-links a { color: rgba(255,255,255,0.85); text-decoration: none; padding: 8px 16px; border-radius: 4px; font-size: 15px; }
        .nav-links a:hover, .nav-links a.active { background: rgba(255,255,255,0.2); color: white; }
        .container { max-width: 900px; margin: 30px auto; padding: 0 20px; }
        .breadcrumb { margin-bottom: 20px; font-size: 14px; color: #999; }
        .breadcrumb a { color: #667eea; text-decoration: none; }
        .detail-card { background: white; border-radius: 12px; padding: 40px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .detail-top { display: flex; align-items: flex-start; margin-bottom: 30px; }
        .detail-avatar { width: 120px; height: 120px; border-radius: 50%; object-fit: cover; margin-right: 30px; flex-shrink: 0; background: #667eea; }
        .detail-info h2 { font-size: 24px; color: #333; margin-bottom: 8px; }
        .detail-info .title { font-size: 16px; color: #667eea; margin-bottom: 12px; }
        .detail-info .field { font-size: 14px; color: #666; margin-bottom: 8px; }
        .detail-info .phone { font-size: 14px; color: #999; }
        .section-title { font-size: 18px; color: #333; margin: 30px 0 15px; padding-bottom: 10px; border-bottom: 2px solid #667eea; display: inline-block; }
        .intro-text { font-size: 15px; color: #555; line-height: 1.8; white-space: pre-wrap; }
        .btn { display: inline-block; padding: 12px 32px; border-radius: 6px; text-decoration: none; font-size: 15px; transition: all 0.3s; border: none; cursor: pointer; margin-top: 30px; }
        .btn-primary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .btn-primary:hover { opacity: 0.9; }
        .btn-back { background: #f5f5f5; color: #666; margin-left: 12px; }
        .btn-back:hover { background: #e8e8e8; }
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
        </div>
    </div>
    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/index">首页</a> &gt;
            <a href="${pageContext.request.contextPath}/expert/list">专家预约</a> &gt;
            专家详情
        </div>
        <div class="detail-card">
            <div class="detail-top">
                <c:choose>
                    <c:when test="${expert.expertAvatar != null && expert.expertAvatar != ''}">
                        <img src="${pageContext.request.contextPath}${expert.expertAvatar}" class="detail-avatar" alt="">
                    </c:when>
                    <c:otherwise>
                        <div class="detail-avatar" style="display:flex;align-items:center;justify-content:center;color:#fff;font-size:48px;">&#128104;&#8205;&#9877;&#65039;</div>
                    </c:otherwise>
                </c:choose>
                <div class="detail-info">
                    <h2>${expert.expertName}</h2>
                    <div class="title">${expert.expertTitle}</div>
                    <div class="field">擅长领域：${expert.expertField}</div>
                    <div class="phone">联系电话：${expert.expertPhone}</div>
                </div>
            </div>
            <div class="section-title">专家简介</div>
            <div class="intro-text">${expert.expertIntro}</div>
            <c:if test="${expert.status == 1}">
                <a href="${pageContext.request.contextPath}/expert/book/${expert.id}" class="btn btn-primary">立即预约</a>
            </c:if>
            <a href="${pageContext.request.contextPath}/expert/list" class="btn btn-back">返回列表</a>
        </div>
    </div>
</body>
</html>