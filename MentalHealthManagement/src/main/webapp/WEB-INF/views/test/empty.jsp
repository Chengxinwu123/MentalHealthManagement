<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>暂无题目 - 心理健康管理系统</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f0f2f5; min-height: 100vh; display: flex; align-items: center; justify-content: center; }
        .empty-card { background: white; border-radius: 12px; padding: 60px; text-align: center; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .empty-card p { font-size: 18px; color: #999; margin-bottom: 20px; }
        .empty-card a { color: #667eea; text-decoration: none; font-size: 15px; }
    </style>
</head>
<body>
    <div class="empty-card">
        <p>暂无测试题目</p>
        <a href="${pageContext.request.contextPath}/index">返回首页</a>
    </div>
</body>
</html>