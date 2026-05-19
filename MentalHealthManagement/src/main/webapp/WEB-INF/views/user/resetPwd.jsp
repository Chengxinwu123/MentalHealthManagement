<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>密码重置 - 心理健康管理系统</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f0f2f5; min-height: 100vh; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 0 40px; display: flex; justify-content: space-between; align-items: center; height: 64px; box-shadow: 0 2px 8px rgba(0,0,0,0.15); }
        .header h1 { color: white; font-size: 22px; cursor: pointer; }
        .container { max-width: 500px; margin: 30px auto; padding: 0 20px; }
        .breadcrumb { margin-bottom: 20px; font-size: 14px; color: #999; }
        .breadcrumb a { color: #667eea; text-decoration: none; }
        .form-card { background: white; border-radius: 12px; padding: 40px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .form-card h2 { font-size: 24px; color: #333; margin-bottom: 30px; text-align: center; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #333; font-weight: bold; font-size: 14px; }
        .form-group input { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; transition: border-color 0.3s; }
        .form-group input:focus { outline: none; border-color: #667eea; }
        .btn { width: 100%; padding: 14px; border: none; border-radius: 6px; font-size: 16px; cursor: pointer; transition: opacity 0.3s; }
        .btn-primary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .btn-primary:hover { opacity: 0.9; }
        .msg { text-align: center; margin-bottom: 16px; padding: 10px; border-radius: 6px; font-size: 14px; }
        .error-msg { background: #fff2f0; color: #ff4d4f; }
        .success-msg { background: #f6ffed; color: #52c41a; }
    </style>
</head>
<body>
    <div class="header">
        <h1 style="color:white;cursor:pointer;" onclick="location.href='${pageContext.request.contextPath}/index'">心理健康管理系统</h1>
    </div>
    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/index">首页</a> &gt; 密码重置
        </div>
        <div class="form-card">
            <h2>密码重置</h2>
            <c:if test="${not empty errorMsg}"><div class="msg error-msg">${errorMsg}</div></c:if>
            <c:if test="${not empty successMsg}"><div class="msg success-msg">${successMsg}</div></c:if>
            <form action="${pageContext.request.contextPath}/user/resetPwd" method="post">
                <div class="form-group">
                    <label>原密码</label>
                    <input type="password" name="oldPassword" placeholder="请输入原密码" required>
                </div>
                <div class="form-group">
                    <label>新密码</label>
                    <input type="password" name="newPassword" placeholder="请输入新密码" required>
                </div>
                <div class="form-group">
                    <label>确认新密码</label>
                    <input type="password" name="confirmPassword" placeholder="请再次输入新密码" required>
                </div>
                <button type="submit" class="btn btn-primary">确认修改</button>
            </form>
        </div>
    </div>
</body>
</html>