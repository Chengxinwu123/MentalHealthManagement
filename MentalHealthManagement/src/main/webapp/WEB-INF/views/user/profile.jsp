<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>个人信息 - 心理健康管理系统</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f0f2f5; min-height: 100vh; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 0 40px; display: flex; justify-content: space-between; align-items: center; height: 64px; box-shadow: 0 2px 8px rgba(0,0,0,0.15); }
        .header h1 { color: white; font-size: 22px; cursor: pointer; }
        .container { max-width: 700px; margin: 30px auto; padding: 0 20px; }
        .breadcrumb { margin-bottom: 20px; font-size: 14px; color: #999; }
        .breadcrumb a { color: #667eea; text-decoration: none; }
        .form-card { background: white; border-radius: 12px; padding: 40px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .form-card h2 { font-size: 24px; color: #333; margin-bottom: 30px; text-align: center; }
        .avatar-section { text-align: center; margin-bottom: 30px; }
        .avatar-preview { width: 100px; height: 100px; border-radius: 50%; object-fit: cover; border: 3px solid #667eea; margin-bottom: 12px; background: #e8e8e8; }
        .avatar-upload-btn { display: inline-block; padding: 6px 16px; background: #f5f5f5; border: 1px solid #ddd; border-radius: 4px; cursor: pointer; font-size: 13px; color: #666; transition: all 0.3s; }
        .avatar-upload-btn:hover { border-color: #667eea; color: #667eea; }
        .avatar-upload-btn input { display: none; }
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
            <a href="${pageContext.request.contextPath}/index">首页</a> &gt; 个人信息修改
        </div>
        <div class="form-card">
            <h2>个人信息修改</h2>
            <c:if test="${not empty errorMsg}"><div class="msg error-msg">${errorMsg}</div></c:if>
            <c:if test="${not empty successMsg}"><div class="msg success-msg">${successMsg}</div></c:if>
            <div class="avatar-section">
                <c:choose>
                    <c:when test="${user.avatar != null && user.avatar != ''}">
                        <img src="${pageContext.request.contextPath}${user.avatar}" class="avatar-preview" id="avatarPreview" alt="头像">
                    </c:when>
                    <c:otherwise>
                        <img src="" class="avatar-preview" id="avatarPreview" alt="头像" style="display:none;">
                        <div class="avatar-preview" id="avatarDefault" style="display:flex;align-items:center;justify-content:center;color:#fff;font-size:36px;background:#667eea;">${user.username.substring(0,1)}</div>
                    </c:otherwise>
                </c:choose>
                <br>
                <label class="avatar-upload-btn">
                    更换头像
                    <input type="file" id="avatarFile" accept="image/*" onchange="uploadAvatar()">
                </label>
            </div>
            <form action="${pageContext.request.contextPath}/user/updateProfile" method="post">
                <div class="form-group">
                    <label>真实姓名</label>
                    <input type="text" name="username" value="${user.username}" required>
                </div>
                <div class="form-group">
                    <label>手机号</label>
                    <input type="text" name="phone" value="${user.phone}" required>
                </div>
                <div class="form-group">
                    <label>昵称</label>
                    <input type="text" name="nickname" value="${user.nickname}">
                </div>
                <div class="form-group">
                    <label>所在学校</label>
                    <input type="text" name="school" value="${user.school}">
                </div>
                <div class="form-group">
                    <label>邮箱</label>
                    <input type="email" name="email" value="${user.email}">
                </div>
                <button type="submit" class="btn btn-primary">保存修改</button>
            </form>
        </div>
    </div>
    <script>
        function uploadAvatar() {
            var file = document.getElementById('avatarFile').files[0];
            if (!file) return;
            var formData = new FormData();
            formData.append('file', file);
            fetch('${pageContext.request.contextPath}/user/uploadAvatar', {
                method: 'POST',
                body: formData
            }).then(function(res) { return res.json(); })
              .then(function(data) {
                if (data.success) {
                    var preview = document.getElementById('avatarPreview');
                    var def = document.getElementById('avatarDefault');
                    preview.src = '${pageContext.request.contextPath}' + data.avatarPath;
                    preview.style.display = 'block';
                    if (def) def.style.display = 'none';
                    alert('头像上传成功');
                    location.reload();
                } else {
                    alert(data.msg || '上传失败');
                }
            });
        }
    </script>
</body>
</html>