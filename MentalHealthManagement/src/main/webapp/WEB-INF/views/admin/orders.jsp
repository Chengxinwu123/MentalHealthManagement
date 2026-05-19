<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>预约管理 - 管理后台</title>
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
        .content { padding: 24px; }
        .card { background: white; border-radius: 12px; padding: 24px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .card-header h3 { font-size: 18px; color: #333; margin-bottom: 20px; }
        .btn { padding: 6px 16px; border: none; border-radius: 6px; font-size: 13px; cursor: pointer; }
        .btn-success { background: #52c41a; color: white; }
        .btn-info { background: #1890ff; color: white; }
        .btn-warning { background: #fa8c16; color: white; }
        .btn-sm { padding: 3px 10px; font-size: 12px; }
        table { width: 100%; border-collapse: collapse; }
        th { background: #fafafa; padding: 12px; text-align: left; font-size: 13px; color: #666; border-bottom: 1px solid #eee; }
        td { padding: 12px; font-size: 13px; color: #333; border-bottom: 1px solid #f5f5f5; }
        .status-tag { display: inline-block; padding: 2px 10px; border-radius: 10px; font-size: 12px; }
        .status-0 { background: #fff7e6; color: #fa8c16; }
        .status-1 { background: #e6f7e6; color: #52c41a; }
        .status-2 { background: #e6f7ff; color: #1890ff; }
        .status-3 { background: #f5f5f5; color: #999; }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="sidebar-header"><h2>心理健康管理系统</h2></div>
        <div class="nav-menu">
            <a href="${pageContext.request.contextPath}/admin/index" class="nav-item"><span>&#127968;</span>后台首页</a>
            <a href="${pageContext.request.contextPath}/admin/users" class="nav-item"><span>&#128101;</span>用户管理</a>
            <a href="${pageContext.request.contextPath}/admin/articles" class="nav-item"><span>&#128214;</span>文章管理</a>
            <a href="${pageContext.request.contextPath}/admin/experts" class="nav-item"><span>&#128104;&#8205;&#9877;&#65039;</span>专家管理</a>
            <a href="${pageContext.request.contextPath}/admin/orders" class="nav-item active"><span>&#128197;</span>预约管理</a>
            <a href="${pageContext.request.contextPath}/admin/questions" class="nav-item"><span>&#10067;</span>题库管理</a>
            <a href="${pageContext.request.contextPath}/admin/scores" class="nav-item"><span>&#127942;</span>成绩管理</a>
        </div>
    </div>
    <div class="main">
        <div class="topbar"><h3>预约管理</h3></div>
        <div class="content">
            <div class="card">
                <div class="card-header"><h3>预约记录列表</h3></div>
                <table>
                    <tr><th>ID</th><th>学生ID</th><th>专家</th><th>职称</th><th>预约时间</th><th>咨询原因</th><th>状态</th><th>操作</th></tr>
                    <c:forEach items="${orders}" var="o">
                        <tr>
                            <td>${o.id}</td><td>${o.userId}</td><td>${o.expertName}</td><td>${o.expertTitle}</td>
                            <td><fmt:formatDate value="${o.orderTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                            <td>${o.orderReason}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${o.orderStatus==0}"><span class="status-tag status-0">待确认</span></c:when>
                                    <c:when test="${o.orderStatus==1}"><span class="status-tag status-1">已同意</span></c:when>
                                    <c:when test="${o.orderStatus==2}"><span class="status-tag status-2">已完成</span></c:when>
                                    <c:when test="${o.orderStatus==3}"><span class="status-tag status-3">已取消</span></c:when>
                                </c:choose>
                            </td>
                            <td>
                                <c:if test="${o.orderStatus==0}">
                                    <button class="btn btn-success btn-sm" onclick="updateStatus(${o.id},1)">同意</button>
                                    <button class="btn btn-warning btn-sm" onclick="updateStatus(${o.id},3)">拒绝</button>
                                </c:if>
                                <c:if test="${o.orderStatus==1}">
                                    <button class="btn btn-info btn-sm" onclick="updateStatus(${o.id},2)">完成</button>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </div>
        </div>
    </div>
    <script>
        function updateStatus(id, status) {
            var msg = status==1?'同意该预约？':status==2?'标记为已完成？':'拒绝该预约？';
            if (!confirm(msg)) return;
            fetch('${pageContext.request.contextPath}/admin/order/status', {
                method: 'POST', headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'orderId=' + id + '&status=' + status
            }).then(function(r){return r.json();}).then(function(d){
                if(d.success){alert('操作成功');location.reload();}else{alert('操作失败');}
            });
        }
    </script>
</body>
</html>