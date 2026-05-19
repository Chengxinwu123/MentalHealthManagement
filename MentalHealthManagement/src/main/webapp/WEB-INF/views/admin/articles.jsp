<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>文章管理 - 管理后台</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f0f2f5; min-height: 100vh; display: flex; }
        .sidebar { width: 240px; background: linear-gradient(180deg, #2c3e50 0%, #34495e 100%); min-height: 100vh; position: fixed; left: 0; top: 0; }
        .sidebar-header { padding: 24px 20px; text-align: center; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .sidebar-header h2 { color: white; font-size: 18px; }
        .nav-menu { padding: 16px 0; }
        .nav-item { display: block; padding: 14px 24px; color: rgba(255,255,255,0.7); text-decoration: none; font-size: 14px; border-left: 3px solid transparent; }
        .nav-item:hover, .nav-item.active { background: rgba(255,255,255,0.1); color: white; border-left-color: #667eea; }
        .nav-item span { margin-right: 10px; }
        .main { margin-left: 240px; flex: 1; }
        .topbar { background: white; padding: 0 30px; height: 60px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 1px 4px rgba(0,0,0,0.08); position: sticky; top: 0; z-index: 50; }
        .topbar h3 { font-size: 18px; color: #333; }
        .topbar-right a { color: #667eea; text-decoration: none; font-size: 14px; margin-left: 16px; }
        .content { padding: 24px; }
        .card { background: white; border-radius: 12px; padding: 24px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .card-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .card-header h3 { font-size: 18px; color: #333; }
        .btn { padding: 8px 20px; border: none; border-radius: 6px; font-size: 14px; cursor: pointer; text-decoration: none; display: inline-block; }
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
        .status-on { color: #52c41a; }
        .status-off { color: #ff4d4f; }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="sidebar-header"><h2>心理健康管理系统</h2></div>
        <div class="nav-menu">
            <a href="${pageContext.request.contextPath}/admin/index" class="nav-item"><span>&#127968;</span>后台首页</a>
            <a href="${pageContext.request.contextPath}/admin/users" class="nav-item"><span>&#128101;</span>用户管理</a>
            <a href="${pageContext.request.contextPath}/admin/articles" class="nav-item active"><span>&#128214;</span>文章管理</a>
            <a href="${pageContext.request.contextPath}/admin/experts" class="nav-item"><span>&#128104;&#8205;&#9877;&#65039;</span>专家管理</a>
            <a href="${pageContext.request.contextPath}/admin/orders" class="nav-item"><span>&#128197;</span>预约管理</a>
            <a href="${pageContext.request.contextPath}/admin/questions" class="nav-item"><span>&#10067;</span>题库管理</a>
            <a href="${pageContext.request.contextPath}/admin/scores" class="nav-item"><span>&#127942;</span>成绩管理</a>
        </div>
    </div>
    <div class="main">
        <div class="topbar">
            <h3>文章管理</h3>
            <div class="topbar-right"><a href="${pageContext.request.contextPath}/user/logout">退出登录</a></div>
        </div>
        <div class="content">
            <c:if test="${not empty msg}"><div class="msg">${msg}</div></c:if>
            <div class="card">
                <div class="card-header">
                    <h3>文章列表</h3>
                    <a href="${pageContext.request.contextPath}/admin/article/add" class="btn btn-primary">+ 添加文章</a>
                </div>
                <table>
                    <tr><th>ID</th><th>标题</th><th>状态</th><th>发布时间</th><th>操作</th></tr>
                    <c:forEach items="${articles}" var="a">
                        <tr>
                            <td>${a.id}</td>
                            <td>${a.articleTitle}</td>
                            <td><c:choose><c:when test="${a.status==1}"><span class="status-on">正常</span></c:when><c:otherwise><span class="status-off">下架</span></c:otherwise></c:choose></td>
                            <td><fmt:formatDate value="${a.publishTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                            <td class="action-btns">
                                <a href="${pageContext.request.contextPath}/admin/article/edit/${a.id}" class="btn btn-primary btn-sm">编辑</a>
                                <button class="btn btn-danger btn-sm" onclick="deleteArticle(${a.id})">删除</button>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </div>
        </div>
    </div>
    <script>
        function deleteArticle(id) {
            if (!confirm('确定删除该文章？')) return;
            fetch('${pageContext.request.contextPath}/admin/article/delete', {
                method: 'POST', headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'id=' + id
            }).then(function(r){return r.json();}).then(function(d){
                if(d.success){alert('删除成功');location.reload();}else{alert('删除失败');}
            });
        }
    </script>
</body>
</html>