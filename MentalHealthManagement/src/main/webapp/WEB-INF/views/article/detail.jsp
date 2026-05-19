<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${article.articleTitle} - 心理健康管理系统</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f0f2f5; min-height: 100vh; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 0 40px; display: flex; justify-content: space-between; align-items: center; height: 64px; box-shadow: 0 2px 8px rgba(0,0,0,0.15); }
        .header h1 { color: white; font-size: 22px; cursor: pointer; }
        .header-right { display: flex; align-items: center; gap: 20px; }
        .nav-links a { color: rgba(255,255,255,0.85); text-decoration: none; padding: 8px 16px; border-radius: 4px; transition: all 0.3s; font-size: 15px; }
        .nav-links a:hover, .nav-links a.active { background: rgba(255,255,255,0.2); color: white; }
        .container { max-width: 900px; margin: 30px auto; padding: 0 20px; }
        .breadcrumb { margin-bottom: 20px; font-size: 14px; color: #999; }
        .breadcrumb a { color: #667eea; text-decoration: none; }
        .breadcrumb a:hover { text-decoration: underline; }
        .article-card { background: white; border-radius: 12px; padding: 40px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .article-card h1 { font-size: 28px; color: #333; margin-bottom: 16px; line-height: 1.4; }
        .article-meta { font-size: 13px; color: #bbb; margin-bottom: 30px; padding-bottom: 20px; border-bottom: 1px solid #eee; }
        .article-img { width: 100%; max-height: 400px; object-fit: cover; border-radius: 8px; margin-bottom: 30px; }
        .article-content { font-size: 16px; color: #555; line-height: 2; white-space: pre-wrap; }
        .back-btn { display: inline-block; margin-top: 30px; padding: 10px 24px; background: #667eea; color: white; border-radius: 6px; text-decoration: none; transition: background 0.3s; }
        .back-btn:hover { background: #5568d8; }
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
        </div>
    </div>
    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/index">首页</a> &gt;
            <a href="${pageContext.request.contextPath}/article/list">心理文章</a> &gt;
            文章详情
        </div>
        <div class="article-card">
            <h1>${article.articleTitle}</h1>
            <div class="article-meta">发布时间：${article.publishTime}</div>
            <c:if test="${article.articleImg != null && article.articleImg != ''}">
                <img src="${pageContext.request.contextPath}${article.articleImg}" class="article-img" alt="">
            </c:if>
            <div class="article-content">${article.articleContent}</div>
            <a href="${pageContext.request.contextPath}/article/list" class="back-btn">返回文章列表</a>
        </div>
    </div>
</body>
</html>