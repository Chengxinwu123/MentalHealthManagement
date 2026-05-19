<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>编辑文章 - 管理后台</title>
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
        .card { background: white; border-radius: 12px; padding: 30px; box-shadow: 0 2px 8px rgba(0,0,0,0.06); max-width: 800px; }
        .card h3 { margin-bottom: 24px; color: #333; }
        .form-group { margin-bottom: 16px; }
        .form-group label { display: block; margin-bottom: 6px; font-size: 14px; color: #333; font-weight: bold; }
        .form-group input, .form-group textarea, .form-group select { width: 100%; padding: 10px 12px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; }
        .form-group textarea { height: 300px; resize: vertical; }
        .form-group input:focus, .form-group textarea:focus { outline: none; border-color: #667eea; }
        .btn { padding: 10px 24px; border: none; border-radius: 6px; font-size: 14px; cursor: pointer; }
        .btn-primary { background: #667eea; color: white; }
        .btn-primary:hover { background: #5568d8; }
        .btn-back { background: #f5f5f5; color: #666; margin-left: 10px; text-decoration: none; }
        .upload-area { border: 2px dashed #ddd; border-radius: 8px; padding: 30px; text-align: center; cursor: pointer; transition: all 0.3s; position: relative; min-height: 180px; display: flex; flex-direction: column; align-items: center; justify-content: center; }
        .upload-area:hover, .upload-area.dragover { border-color: #667eea; background: #f8f9ff; }
        .upload-area .icon { font-size: 48px; color: #ccc; margin-bottom: 8px; }
        .upload-area p { color: #999; font-size: 14px; }
        .upload-area p span { color: #667eea; }
        .upload-area input[type="file"] { display: none; }
        .upload-preview { margin-top: 12px; }
        .upload-preview img { max-width: 200px; max-height: 120px; border-radius: 6px; border: 1px solid #eee; }
        .upload-preview .url-text { margin-top: 6px; font-size: 12px; color: #999; word-break: break-all; }
        .upload-progress { display: none; margin-top: 10px; width: 100%; }
        .upload-progress .bar { height: 4px; background: #667eea; border-radius: 2px; width: 0; transition: width 0.3s; }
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
        <div class="topbar"><h3>编辑文章</h3></div>
        <div class="content">
            <div class="card">
                <h3>编辑文章</h3>
                <form action="${pageContext.request.contextPath}/admin/article/update" method="post" id="articleForm">
                    <input type="hidden" name="id" value="${article.id}">
                    <div class="form-group"><label>文章标题</label><input type="text" name="articleTitle" value="${article.articleTitle}" required></div>
                    <div class="form-group">
                        <label>封面图片</label>
                        <div class="upload-area" id="uploadArea">
                            <div class="icon">+</div>
                            <p>点击更换图片 或 拖拽图片到此处</p>
                            <p><span>支持 JPG、PNG、GIF 格式</span></p>
                            <input type="file" id="fileInput" accept="image/*">
                        </div>
                        <div class="upload-progress" id="uploadProgress"><div class="bar" id="progressBar"></div></div>
                        <div class="upload-preview" id="uploadPreview">
                            <% if (request.getAttribute("article") != null && ((com.mental.entity.Article)request.getAttribute("article")).getArticleImg() != null && !((com.mental.entity.Article)request.getAttribute("article")).getArticleImg().isEmpty()) { %>
                                <img src="${pageContext.request.contextPath}${article.articleImg}">
                                <div class="url-text">${article.articleImg}</div>
                            <% } %>
                        </div>
                        <input type="hidden" name="articleImg" id="articleImg" value="${article.articleImg}">
                    </div>
                    <div class="form-group"><label>状态</label><select name="status"><option value="1" ${article.status==1?'selected':''}>正常</option><option value="0" ${article.status==0?'selected':''}>下架</option></select></div>
                    <div class="form-group"><label>文章内容</label><textarea name="articleContent" required>${article.articleContent}</textarea></div>
                    <button type="submit" class="btn btn-primary">保存修改</button>
                    <a href="${pageContext.request.contextPath}/admin/articles" class="btn btn-back">返回</a>
                </form>
            </div>
        </div>
    </div>
    <script>
        (function() {
            var uploadArea = document.getElementById('uploadArea');
            var fileInput = document.getElementById('fileInput');
            var uploadPreview = document.getElementById('uploadPreview');
            var uploadProgress = document.getElementById('uploadProgress');
            var progressBar = document.getElementById('progressBar');
            var articleImg = document.getElementById('articleImg');

            uploadArea.addEventListener('click', function() { fileInput.click(); });
            uploadArea.addEventListener('dragover', function(e) { e.preventDefault(); uploadArea.classList.add('dragover'); });
            uploadArea.addEventListener('dragleave', function() { uploadArea.classList.remove('dragover'); });
            uploadArea.addEventListener('drop', function(e) {
                e.preventDefault(); uploadArea.classList.remove('dragover');
                if (e.dataTransfer.files.length > 0) uploadFile(e.dataTransfer.files[0]);
            });
            fileInput.addEventListener('change', function() {
                if (fileInput.files.length > 0) uploadFile(fileInput.files[0]);
            });

            function uploadFile(file) {
                if (!file.type.startsWith('image/')) { alert('请选择图片文件'); return; }
                var formData = new FormData();
                formData.append('file', file);
                formData.append('type', 'article');
                uploadProgress.style.display = 'block';
                progressBar.style.width = '0%';
                var xhr = new XMLHttpRequest();
                xhr.open('POST', '${pageContext.request.contextPath}/admin/upload');
                xhr.upload.onprogress = function(e) { if (e.lengthComputable) progressBar.style.width = (e.loaded / e.total * 100) + '%'; };
                xhr.onload = function() {
                    uploadProgress.style.display = 'none';
                    if (xhr.status === 200) {
                        var data = JSON.parse(xhr.responseText);
                        if (data.success) {
                            articleImg.value = data.url;
                            uploadPreview.innerHTML = '<img src="${pageContext.request.contextPath}' + data.url + '"><div class="url-text">' + data.url + '</div>';
                        } else { alert(data.msg); }
                    } else { alert('上传失败'); }
                };
                xhr.send(formData);
            }
        })();
    </script>
</body>
</html>