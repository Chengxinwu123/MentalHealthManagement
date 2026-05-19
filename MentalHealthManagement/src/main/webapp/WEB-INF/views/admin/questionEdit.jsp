<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑题目 - 管理后台</title>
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
        .topbar { background: white; padding: 0 30px; height: 60px; box-shadow: 0 1px 4px rgba(0,0,0,0.08); }
        .topbar h3 { font-size: 18px; color: #333; line-height: 60px; }
        .content { padding: 24px; }
        .card { background: white; border-radius: 12px; padding: 30px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); max-width: 700px; }
        .card h3 { margin-bottom: 24px; color: #333; }
        .form-group { margin-bottom: 16px; }
        .form-group label { display: block; margin-bottom: 6px; font-size: 14px; color: #333; font-weight: bold; }
        .form-group input, .form-group textarea, .form-group select { width: 100%; padding: 10px 12px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; }
        .form-group textarea { height: 80px; resize: vertical; }
        .form-group input:focus, .form-group textarea:focus { outline: none; border-color: #667eea; }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
        .btn { padding: 10px 24px; border: none; border-radius: 6px; font-size: 14px; cursor: pointer; }
        .btn-primary { background: #667eea; color: white; }
        .btn-back { background: #f5f5f5; color: #666; margin-left: 10px; text-decoration: none; }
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
            <a href="${pageContext.request.contextPath}/admin/orders" class="nav-item"><span>&#128197;</span>预约管理</a>
            <a href="${pageContext.request.contextPath}/admin/questions" class="nav-item active"><span>&#10067;</span>题库管理</a>
            <a href="${pageContext.request.contextPath}/admin/scores" class="nav-item"><span>&#127942;</span>成绩管理</a>
        </div>
    </div>
    <div class="main">
        <div class="topbar"><h3>编辑题目</h3></div>
        <div class="content">
            <div class="card">
                <h3>编辑测试题目</h3>
                <form action="${pageContext.request.contextPath}/admin/question/update" method="post">
                    <input type="hidden" name="id" value="${question.id}">
                    <div class="form-row">
                        <div class="form-group"><label>题号</label><input type="number" name="questionNo" value="${question.questionNo}" required></div>
                        <div class="form-group"><label>分值</label><input type="number" name="questionScore" value="${question.questionScore}" required></div>
                    </div>
                    <div class="form-group"><label>题目内容</label><textarea name="questionContent" required>${question.questionContent}</textarea></div>
                    <div class="form-group"><label>选项A</label><input type="text" name="optionA" value="${question.optionA}" required></div>
                    <div class="form-group"><label>选项B</label><input type="text" name="optionB" value="${question.optionB}" required></div>
                    <div class="form-group"><label>选项C</label><input type="text" name="optionC" value="${question.optionC}" required></div>
                    <div class="form-group"><label>选项D</label><input type="text" name="optionD" value="${question.optionD}" required></div>
                    <div class="form-group"><label>正确答案</label><select name="rightAnswer">
                        <option value="A" ${question.rightAnswer=='A'?'selected':''}>A</option>
                        <option value="B" ${question.rightAnswer=='B'?'selected':''}>B</option>
                        <option value="C" ${question.rightAnswer=='C'?'selected':''}>C</option>
                        <option value="D" ${question.rightAnswer=='D'?'selected':''}>D</option>
                    </select></div>
                    <button type="submit" class="btn btn-primary">保存修改</button>
                    <a href="${pageContext.request.contextPath}/admin/questions" class="btn btn-back">返回</a>
                </form>
            </div>
        </div>
    </div>
</body>
</html>