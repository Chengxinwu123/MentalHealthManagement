<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>我的预约 - 心理健康管理系统</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f0f2f5; min-height: 100vh; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 0 40px; display: flex; justify-content: space-between; align-items: center; height: 64px; box-shadow: 0 2px 8px rgba(0,0,0,0.15); }
        .header h1 { color: white; font-size: 22px; cursor: pointer; }
        .container { max-width: 900px; margin: 30px auto; padding: 0 20px; }
        .breadcrumb { margin-bottom: 20px; font-size: 14px; color: #999; }
        .breadcrumb a { color: #667eea; text-decoration: none; }
        .page-title { font-size: 24px; color: #333; margin-bottom: 24px; }
        .msg { text-align: center; margin-bottom: 16px; padding: 10px; border-radius: 6px; font-size: 14px; }
        .success-msg { background: #f6ffed; color: #52c41a; }
        .order-table { width: 100%; background: white; border-radius: 12px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .order-table th { background: #fafafa; padding: 14px 16px; text-align: left; font-size: 14px; color: #666; border-bottom: 1px solid #eee; }
        .order-table td { padding: 14px 16px; font-size: 14px; color: #333; border-bottom: 1px solid #f5f5f5; }
        .status-tag { display: inline-block; padding: 2px 10px; border-radius: 10px; font-size: 12px; }
        .status-0 { background: #fff7e6; color: #fa8c16; }
        .status-1 { background: #e6f7e6; color: #52c41a; }
        .status-2 { background: #e6f7ff; color: #1890ff; }
        .status-3 { background: #f5f5f5; color: #999; }
        .cancel-btn { padding: 4px 12px; background: #ff4d4f; color: white; border: none; border-radius: 4px; cursor: pointer; font-size: 12px; }
        .cancel-btn:hover { background: #ff7875; }
        .empty-tip { text-align: center; padding: 60px; color: #999; font-size: 16px; background: white; border-radius: 12px; }
    </style>
</head>
<body>
    <div class="header">
        <h1 style="color:white;cursor:pointer;" onclick="location.href='${pageContext.request.contextPath}/index'">心理健康管理系统</h1>
    </div>
    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/index">首页</a> &gt; 我的预约
        </div>
        <h2 class="page-title">我的预约</h2>
        <c:if test="${not empty successMsg}"><div class="msg success-msg">${successMsg}</div></c:if>
        <c:choose>
            <c:when test="${not empty orders}">
                <table class="order-table">
                    <tr>
                        <th>专家姓名</th>
                        <th>职称</th>
                        <th>预约时间</th>
                        <th>咨询原因</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                    <c:forEach items="${orders}" var="order">
                        <tr>
                            <td>${order.expertName}</td>
                            <td>${order.expertTitle}</td>
                            <td><fmt:formatDate value="${order.orderTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                            <td>${order.orderReason}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${order.orderStatus == 0}"><span class="status-tag status-0">待确认</span></c:when>
                                    <c:when test="${order.orderStatus == 1}"><span class="status-tag status-1">已同意</span></c:when>
                                    <c:when test="${order.orderStatus == 2}"><span class="status-tag status-2">已完成</span></c:when>
                                    <c:when test="${order.orderStatus == 3}"><span class="status-tag status-3">已取消</span></c:when>
                                </c:choose>
                            </td>
                            <td>
                                <c:if test="${order.orderStatus == 0}">
                                    <button class="cancel-btn" onclick="cancelOrder(${order.id})">取消预约</button>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </c:when>
            <c:otherwise>
                <div class="empty-tip">暂无预约记录</div>
            </c:otherwise>
        </c:choose>
    </div>
    <script>
        function cancelOrder(id) {
            if (!confirm('确定要取消这个预约吗？')) return;
            fetch('${pageContext.request.contextPath}/user/cancelOrder', {
                method: 'POST',
                headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'orderId=' + id
            }).then(function(res) { return res.json(); })
              .then(function(data) {
                if (data.success) {
                    alert('取消成功');
                    location.reload();
                } else {
                    alert('取消失败');
                }
            });
        }
    </script>
</body>
</html>