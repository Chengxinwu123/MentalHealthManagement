<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>预约专家 - 心理健康管理系统</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f0f2f5; min-height: 100vh; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 0 40px; display: flex; justify-content: space-between; align-items: center; height: 64px; box-shadow: 0 2px 8px rgba(0,0,0,0.15); }
        .header h1 { color: white; font-size: 22px; cursor: pointer; }
        .container { max-width: 600px; margin: 30px auto; padding: 0 20px; }
        .breadcrumb { margin-bottom: 20px; font-size: 14px; color: #999; }
        .breadcrumb a { color: #667eea; text-decoration: none; }
        .form-card { background: white; border-radius: 12px; padding: 40px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .form-card h2 { font-size: 24px; color: #333; margin-bottom: 30px; text-align: center; }
        .expert-brief { display: flex; align-items: center; padding: 16px; background: #f9f9f9; border-radius: 8px; margin-bottom: 24px; }
        .expert-brief img { width: 50px; height: 50px; border-radius: 50%; margin-right: 16px; object-fit: cover; }
        .expert-brief .name { font-size: 16px; color: #333; font-weight: bold; }
        .expert-brief .title { font-size: 13px; color: #667eea; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #333; font-weight: bold; font-size: 14px; }
        .form-group input, .form-group textarea { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; transition: border-color 0.3s; }
        .form-group input:focus, .form-group textarea:focus { outline: none; border-color: #667eea; }
        .form-group textarea { height: 100px; resize: vertical; }
        .btn { width: 100%; padding: 14px; border: none; border-radius: 6px; font-size: 16px; cursor: pointer; transition: opacity 0.3s; }
        .btn-primary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .btn-primary:hover { opacity: 0.9; }
        .btn-primary:disabled { opacity: 0.6; cursor: not-allowed; }
        .modal-overlay { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 1000; justify-content: center; align-items: center; }
        .modal-overlay.show { display: flex; }
        .modal-box { background: white; border-radius: 16px; padding: 40px; text-align: center; max-width: 380px; width: 90%; animation: fadeIn 0.3s; }
        @keyframes fadeIn { from { opacity: 0; transform: scale(0.9); } to { opacity: 1; transform: scale(1); } }
        .modal-icon { font-size: 48px; margin-bottom: 16px; }
        .modal-title { font-size: 20px; color: #333; margin-bottom: 12px; }
        .modal-msg { font-size: 14px; color: #666; margin-bottom: 24px; line-height: 1.6; }
        .modal-btn { padding: 10px 32px; border: none; border-radius: 6px; font-size: 15px; cursor: pointer; margin: 0 6px; transition: all 0.3s; }
        .modal-btn-success { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .modal-btn-success:hover { opacity: 0.9; }
        .modal-btn-error { background: #f5f5f5; color: #666; }
        .modal-btn-error:hover { background: #e8e8e8; }
    </style>
</head>
<body>
    <div class="header">
        <h1 style="color:white;cursor:pointer;" onclick="location.href='${pageContext.request.contextPath}/index'">心理健康管理系统</h1>
    </div>
    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/index">首页</a> &gt;
            <a href="${pageContext.request.contextPath}/expert/list">专家预约</a> &gt;
            预约
        </div>
        <div class="form-card">
            <h2>预约专家</h2>
            <div class="expert-brief">
                <c:choose>
                    <c:when test="${expert.expertAvatar != null && expert.expertAvatar != ''}">
                        <img src="${pageContext.request.contextPath}${expert.expertAvatar}" alt="">
                    </c:when>
                    <c:otherwise>
                        <div style="width:50px;height:50px;border-radius:50%;background:#667eea;display:flex;align-items:center;justify-content:center;color:#fff;margin-right:16px;">&#128104;&#8205;&#9877;&#65039;</div>
                    </c:otherwise>
                </c:choose>
                <div>
                    <div class="name">${expert.expertName}</div>
                    <div class="title">${expert.expertTitle}</div>
                </div>
            </div>
            <form id="bookForm">
                <input type="hidden" name="expertId" value="${expert.id}">
                <div class="form-group">
                    <label>预约时间</label>
                    <input type="datetime-local" name="orderTime" required>
                </div>
                <div class="form-group">
                    <label>咨询原因</label>
                    <textarea name="orderReason" placeholder="请简要描述您需要咨询的问题..."></textarea>
                </div>
                <button type="button" class="btn btn-primary" id="submitBtn" onclick="submitBook()">确认预约</button>
            </form>
        </div>
    </div>

    <div class="modal-overlay" id="modal">
        <div class="modal-box">
            <div class="modal-icon" id="modalIcon"></div>
            <div class="modal-title" id="modalTitle"></div>
            <div class="modal-msg" id="modalMsg"></div>
            <div id="modalBtns"></div>
        </div>
    </div>

    <script>
        function showModal(icon, title, msg, btns) {
            document.getElementById('modalIcon').innerHTML = icon;
            document.getElementById('modalTitle').textContent = title;
            document.getElementById('modalMsg').textContent = msg;
            document.getElementById('modalBtns').innerHTML = btns;
            document.getElementById('modal').classList.add('show');
        }

        function hideModal() {
            document.getElementById('modal').classList.remove('show');
        }

        function submitBook() {
            var form = document.getElementById('bookForm');
            var orderTime = form.orderTime.value;
            if (!orderTime) {
                showModal('&#9888;&#65039;', '提示', '请选择预约时间',
                    '<button class="modal-btn modal-btn-error" onclick="hideModal()">确定</button>');
                return;
            }

            var submitBtn = document.getElementById('submitBtn');
            submitBtn.disabled = true;
            submitBtn.textContent = '提交中...';

            var params = 'expertId=' + encodeURIComponent(form.expertId.value) +
                         '&orderTime=' + encodeURIComponent(orderTime) +
                         '&orderReason=' + encodeURIComponent(form.orderReason.value || '');

            fetch('${pageContext.request.contextPath}/expert/book', {
                method: 'POST',
                headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: params
            }).then(function(res) { return res.json(); })
              .then(function(data) {
                submitBtn.disabled = false;
                submitBtn.textContent = '确认预约';
                if (data.success) {
                    showModal('&#9989;', '预约成功', data.msg,
                        '<button class="modal-btn modal-btn-success" onclick="goMyOrders()">查看我的预约</button>' +
                        '<button class="modal-btn modal-btn-error" onclick="goBack()">返回</button>');
                } else {
                    showModal('&#10060;', '预约失败', data.msg,
                        '<button class="modal-btn modal-btn-error" onclick="hideModal()">确定</button>');
                }
            }).catch(function(err) {
                submitBtn.disabled = false;
                submitBtn.textContent = '确认预约';
                showModal('&#10060;', '网络错误', '请检查网络后重试',
                    '<button class="modal-btn modal-btn-error" onclick="hideModal()">确定</button>');
            });
        }

        function goMyOrders() {
            location.href = '${pageContext.request.contextPath}/user/myOrders';
        }

        function goBack() {
            location.href = '${pageContext.request.contextPath}/expert/detail/${expert.id}';
        }
    </script>
</body>
</html>