<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>用户管理 - 管理后台</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f0f2f5; min-height: 100vh; display: flex; }
        .sidebar { width: 240px; background: linear-gradient(180deg, #2c3e50 0%, #34495e 100%); min-height: 100vh; position: fixed; left: 0; top: 0; z-index: 100; }
        .sidebar-header { padding: 24px 20px; text-align: center; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .sidebar-header h2 { color: white; font-size: 18px; }
        .nav-menu { padding: 16px 0; }
        .nav-item { display: block; padding: 14px 24px; color: rgba(255,255,255,0.7); text-decoration: none; font-size: 14px; transition: all 0.3s; border-left: 3px solid transparent; }
        .nav-item:hover, .nav-item.active { background: rgba(255,255,255,0.1); color: white; border-left-color: #667eea; }
        .nav-item span { margin-right: 10px; }
        .main { margin-left: 240px; flex: 1; min-height: 100vh; }
        .topbar { background: white; padding: 0 30px; height: 60px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 1px 4px rgba(0,0,0,0.08); position: sticky; top: 0; z-index: 50; }
        .topbar h3 { font-size: 18px; color: #333; }
        .topbar-right a { color: #667eea; text-decoration: none; font-size: 14px; margin-left: 16px; }
        .content { padding: 24px; }
        .card { background: white; border-radius: 12px; padding: 24px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .card-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .card-header h3 { font-size: 18px; color: #333; }
        .btn { padding: 8px 20px; border: none; border-radius: 6px; font-size: 14px; cursor: pointer; transition: all 0.3s; text-decoration: none; display: inline-block; }
        .btn-primary { background: #667eea; color: white; }
        .btn-primary:hover { background: #5568d8; }
        .btn-danger { background: #ff4d4f; color: white; }
        .btn-danger:hover { background: #ff7875; }
        .btn-sm { padding: 4px 12px; font-size: 12px; }
        table { width: 100%; border-collapse: collapse; }
        th { background: #fafafa; padding: 12px; text-align: left; font-size: 13px; color: #666; border-bottom: 1px solid #eee; }
        td { padding: 12px; font-size: 13px; color: #333; border-bottom: 1px solid #f5f5f5; }
        .action-btns { display: flex; gap: 8px; }
        .msg { padding: 10px 16px; border-radius: 6px; margin-bottom: 16px; font-size: 14px; background: #f6ffed; color: #52c41a; }
        .modal-overlay { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 1000; justify-content: center; align-items: center; }
        .modal-overlay.show { display: flex; }
        .modal-box { background: white; border-radius: 12px; padding: 30px; width: 400px; max-width: 90%; }
        .modal-box h4 { margin-bottom: 16px; color: #333; }
        .modal-box input { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 6px; margin-bottom: 16px; font-size: 14px; }
        .modal-btns { display: flex; gap: 10px; justify-content: flex-end; }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="sidebar-header"><h2>心理健康管理系统</h2></div>
        <div class="nav-menu">
            <a href="${pageContext.request.contextPath}/admin/index" class="nav-item"><span>&#127968;</span>后台首页</a>
            <a href="${pageContext.request.contextPath}/admin/users" class="nav-item active"><span>&#128101;</span>用户管理</a>
            <a href="${pageContext.request.contextPath}/admin/articles" class="nav-item"><span>&#128214;</span>文章管理</a>
            <a href="${pageContext.request.contextPath}/admin/experts" class="nav-item"><span>&#128104;&#8205;&#9877;&#65039;</span>专家管理</a>
            <a href="${pageContext.request.contextPath}/admin/orders" class="nav-item"><span>&#128197;</span>预约管理</a>
            <a href="${pageContext.request.contextPath}/admin/questions" class="nav-item"><span>&#10067;</span>题库管理</a>
            <a href="${pageContext.request.contextPath}/admin/scores" class="nav-item"><span>&#127942;</span>成绩管理</a>
        </div>
    </div>
    <div class="main">
        <div class="topbar">
            <h3>用户管理</h3>
            <div class="topbar-right"><a href="${pageContext.request.contextPath}/user/logout">退出登录</a></div>
        </div>
        <div class="content">
            <c:if test="${not empty msg}"><div class="msg">${msg}</div></c:if>
            <div class="card">
                <div class="card-header">
                    <h3>学生用户列表</h3>
                    <a href="${pageContext.request.contextPath}/admin/user/add" class="btn btn-primary">+ 添加用户</a>
                </div>
                <table>
                    <tr><th>ID</th><th>手机号</th><th>姓名</th><th>昵称</th><th>学校</th><th>邮箱</th><th>注册时间</th><th>操作</th></tr>
                    <c:forEach items="${users}" var="u">
                        <tr>
                            <td>${u.id}</td><td>${u.phone}</td><td>${u.username}</td><td>${u.nickname}</td>
                            <td>${u.school}</td><td>${u.email}</td>
                            <td><fmt:formatDate value="${u.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                            <td class="action-btns">
                                <a href="${pageContext.request.contextPath}/admin/user/edit/${u.id}" class="btn btn-primary btn-sm">编辑</a>
                                <button class="btn btn-primary btn-sm" onclick="resetPwd(${u.id})">重置密码</button>
                                <button class="btn btn-danger btn-sm" onclick="deleteUser(${u.id})">删除</button>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </div>
        </div>
    </div>
    <div class="modal-overlay" id="pwdModal">
        <div class="modal-box">
            <h4>重置密码</h4>
            <input type="password" id="newPwd" placeholder="请输入新密码">
            <div class="modal-btns">
                <button class="btn btn-primary" onclick="confirmResetPwd()">确定</button>
                <button class="btn" onclick="closePwdModal()">取消</button>
            </div>
        </div>
    </div>
    <script>
        var resetId = 0;
        function resetPwd(id) { resetId = id; document.getElementById('pwdModal').classList.add('show'); }
        function closePwdModal() { document.getElementById('pwdModal').classList.remove('show'); }
        function confirmResetPwd() {
            var pwd = document.getElementById('newPwd').value;
            if (!pwd) { alert('请输入密码'); return; }
            fetch('${pageContext.request.contextPath}/admin/user/resetPwd', {
                method: 'POST', headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'id=' + resetId + '&newPassword=' + encodeURIComponent(pwd)
            }).then(function(r){return r.json();}).then(function(d){
                if(d.success){alert('重置成功');closePwdModal();}else{alert('重置失败');}
            });
        }
        function deleteUser(id) {
            if (!confirm('确定删除该用户？')) return;
            fetch('${pageContext.request.contextPath}/admin/user/delete', {
                method: 'POST', headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'id=' + id
            }).then(function(r){return r.json();}).then(function(d){
                if(d.success){alert('删除成功');location.reload();}else{alert('删除失败');}
            });
        }
    </script>
</body>
</html>