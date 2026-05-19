<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>我的测试成绩 - 心理健康管理系统</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f0f2f5; min-height: 100vh; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 0 40px; display: flex; justify-content: space-between; align-items: center; height: 64px; box-shadow: 0 2px 8px rgba(0,0,0,0.15); }
        .header h1 { color: white; font-size: 22px; cursor: pointer; }
        .container { max-width: 900px; margin: 30px auto; padding: 0 20px; }
        .breadcrumb { margin-bottom: 20px; font-size: 14px; color: #999; }
        .breadcrumb a { color: #667eea; text-decoration: none; }
        .page-title { font-size: 24px; color: #333; margin-bottom: 24px; }
        .score-table { width: 100%; background: white; border-radius: 12px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .score-table th { background: #fafafa; padding: 14px 16px; text-align: left; font-size: 14px; color: #666; border-bottom: 1px solid #eee; }
        .score-table td { padding: 14px 16px; font-size: 14px; color: #333; border-bottom: 1px solid #f5f5f5; }
        .score-high { color: #52c41a; font-weight: bold; }
        .score-mid { color: #fa8c16; font-weight: bold; }
        .score-low { color: #ff4d4f; font-weight: bold; }
        .empty-tip { text-align: center; padding: 60px; color: #999; font-size: 16px; background: white; border-radius: 12px; }
        .btn-test { display: inline-block; margin-top: 16px; padding: 10px 24px; background: #667eea; color: white; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .btn-test:hover { background: #5568d8; }
    </style>
</head>
<body>
    <div class="header">
        <h1 style="color:white;cursor:pointer;" onclick="location.href='${pageContext.request.contextPath}/index'">心理健康管理系统</h1>
    </div>
    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/index">首页</a> &gt; 我的测试成绩
        </div>
        <h2 class="page-title">我的测试成绩</h2>
        <c:choose>
            <c:when test="${not empty scores}">
                <table class="score-table">
                    <tr>
                        <th>序号</th>
                        <th>测试时间</th>
                        <th>总分</th>
                        <th>评语</th>
                    </tr>
                    <c:forEach items="${scores}" var="score" varStatus="status">
                        <tr>
                            <td>${status.index + 1}</td>
                            <td><fmt:formatDate value="${score.testTime}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                            <td>
                                <c:choose>
                                    <c:when test="${score.totalScore >= 90}"><span class="score-high">${score.totalScore}</span></c:when>
                                    <c:when test="${score.totalScore >= 60}"><span class="score-mid">${score.totalScore}</span></c:when>
                                    <c:otherwise><span class="score-low">${score.totalScore}</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>${score.remark}</td>
                        </tr>
                    </c:forEach>
                </table>
            </c:when>
            <c:otherwise>
                <div class="empty-tip">
                    暂无测试记录
                    <br>
                    <a href="${pageContext.request.contextPath}/test/start" class="btn-test">去测试</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>