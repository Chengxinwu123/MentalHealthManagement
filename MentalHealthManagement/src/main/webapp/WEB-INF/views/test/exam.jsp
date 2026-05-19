<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>心理测试 - 心理健康管理系统</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f0f2f5; min-height: 100vh; }
        .header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 0 40px; display: flex; justify-content: space-between; align-items: center; height: 64px; box-shadow: 0 2px 8px rgba(0,0,0,0.15); }
        .header h1 { color: white; font-size: 22px; cursor: pointer; }
        .header-right { display: flex; align-items: center; gap: 20px; }
        .nav-links a { color: rgba(255,255,255,0.85); text-decoration: none; padding: 8px 16px; border-radius: 4px; font-size: 15px; }
        .nav-links a:hover, .nav-links a.active { background: rgba(255,255,255,0.2); color: white; }
        .container { max-width: 800px; margin: 30px auto; padding: 0 20px; }
        .page-title { font-size: 28px; color: #333; margin-bottom: 10px; text-align: center; }
        .page-subtitle { font-size: 14px; color: #999; text-align: center; margin-bottom: 30px; }
        .question-card { background: white; border-radius: 12px; padding: 30px; margin-bottom: 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); }
        .question-no { display: inline-block; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; width: 32px; height: 32px; border-radius: 50%; text-align: center; line-height: 32px; font-size: 14px; margin-right: 12px; }
        .question-text { font-size: 16px; color: #333; margin-bottom: 16px; display: inline; }
        .question-score { font-size: 12px; color: #999; margin-top: 8px; }
        .options { margin-top: 16px; }
        .option { display: block; padding: 12px 16px; margin-bottom: 8px; border: 1px solid #e8e8e8; border-radius: 8px; cursor: pointer; transition: all 0.3s; font-size: 14px; color: #555; }
        .option:hover { border-color: #667eea; background: #f0f0ff; }
        .option input { margin-right: 10px; }
        .option.selected { border-color: #667eea; background: #f0f0ff; }
        .submit-area { text-align: center; margin: 30px 0; }
        .btn { padding: 14px 48px; border: none; border-radius: 6px; font-size: 16px; cursor: pointer; transition: all 0.3s; }
        .btn-primary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .btn-primary:hover { opacity: 0.9; }
        .result-overlay { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 1000; justify-content: center; align-items: center; }
        .result-card { background: white; border-radius: 16px; padding: 40px; text-align: center; max-width: 400px; width: 90%; }
        .result-card h2 { font-size: 24px; color: #333; margin-bottom: 20px; }
        .score-circle { width: 120px; height: 120px; border-radius: 50%; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); display: flex; align-items: center; justify-content: center; margin: 0 auto 20px; }
        .score-circle span { font-size: 36px; color: white; font-weight: bold; }
        .result-detail { font-size: 14px; color: #666; margin-bottom: 8px; }
        .result-remark { font-size: 16px; color: #667eea; margin: 16px 0; padding: 12px; background: #f0f0ff; border-radius: 8px; }
        .result-btns { margin-top: 20px; }
        .result-btns a { display: inline-block; padding: 10px 24px; margin: 0 8px; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .btn-result { background: #667eea; color: white; }
        .btn-result:hover { background: #5568d8; }
        .btn-result-outline { border: 1px solid #667eea; color: #667eea; }
        .btn-result-outline:hover { background: #f0f0ff; }
    </style>
</head>
<body>
    <div class="header">
        <h1 onclick="location.href='${pageContext.request.contextPath}/index'">心理健康管理系统</h1>
        <div class="header-right">
            <div class="nav-links">
                <a href="${pageContext.request.contextPath}/index">首页</a>
                <a href="${pageContext.request.contextPath}/article/list">心理文章</a>
                <a href="${pageContext.request.contextPath}/expert/list">专家预约</a>
                <a href="${pageContext.request.contextPath}/test/start" class="active">心理测试</a>
            </div>
        </div>
    </div>
    <div class="container">
        <h2 class="page-title">心理健康测试</h2>
        <p class="page-subtitle">请认真作答每道题目，测试结果仅供参考</p>
        <form id="testForm">
            <c:forEach items="${questions}" var="q" varStatus="status">
                <div class="question-card">
                    <span class="question-no">${status.index + 1}</span>
                    <span class="question-text">${q.questionContent}</span>
                    <div class="question-score">（${q.questionScore}分）</div>
                    <div class="options">
                        <label class="option"><input type="radio" name="q_${q.id}" value="A" required> A. ${q.optionA}</label>
                        <label class="option"><input type="radio" name="q_${q.id}" value="B"> B. ${q.optionB}</label>
                        <label class="option"><input type="radio" name="q_${q.id}" value="C"> C. ${q.optionC}</label>
                        <label class="option"><input type="radio" name="q_${q.id}" value="D"> D. ${q.optionD}</label>
                    </div>
                </div>
            </c:forEach>
            <div class="submit-area">
                <button type="button" class="btn btn-primary" onclick="submitTest()">提交答卷</button>
            </div>
        </form>
    </div>
    <div class="result-overlay" id="resultOverlay">
        <div class="result-card">
            <h2>测试结果</h2>
            <div class="score-circle"><span id="scoreNum">0</span></div>
            <div class="result-detail" id="resultDetail"></div>
            <div class="result-remark" id="resultRemark"></div>
            <div class="result-btns">
                <a href="${pageContext.request.contextPath}/user/myScores" class="btn-result">查看历史成绩</a>
                <a href="${pageContext.request.contextPath}/index" class="btn-result-outline">返回首页</a>
            </div>
        </div>
    </div>
    <script>
        document.querySelectorAll('.option').forEach(function(opt) {
            opt.addEventListener('click', function() {
                var siblings = this.parentElement.querySelectorAll('.option');
                siblings.forEach(function(s) { s.classList.remove('selected'); });
                this.classList.add('selected');
                this.querySelector('input').checked = true;
            });
        });
        function submitTest() {
            var form = document.getElementById('testForm');
            var formData = new FormData(form);
            var answered = 0;
            var total = ${questions.size()};
            formData.forEach(function(val) { if(val) answered++; });
            if(answered < total) {
                alert('请完成所有题目后再提交');
                return;
            }
            fetch('${pageContext.request.contextPath}/test/submit', {
                method: 'POST',
                body: new URLSearchParams(formData)
            }).then(function(res) { return res.json(); })
              .then(function(data) {
                if(data.success) {
                    document.getElementById('scoreNum').textContent = data.totalScore;
                    document.getElementById('resultDetail').textContent = '答对 ' + data.correctCount + ' / ' + data.totalCount + ' 题';
                    document.getElementById('resultRemark').textContent = data.remark;
                    document.getElementById('resultOverlay').style.display = 'flex';
                } else {
                    alert(data.msg || '提交失败');
                }
            });
        }
    </script>
</body>
</html>