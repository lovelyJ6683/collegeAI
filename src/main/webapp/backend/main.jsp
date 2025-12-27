<%@ page import="com.lyj.mapper.ArticleMapper" %>
<%@ page import="com.lyj.pojo.Article" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Collections" %>
<%@ page import="com.lyj.service.ArticleService" %>
<%@ page import="com.lyj.service.impl.ArticleServiceImpl" %><%--
  Created by IntelliJ IDEA.
  User: 13791
  Date: 2025/11/28
  Time: 08:33
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>文章管理 - 人工智能学部后台管理系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif;
        }

        body {
            background-color: #f5f7fa;
            padding: 20px;
            color: #333;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .header {
            text-align: center;
            margin-bottom: 30px;
            padding: 20px 0;
            background: linear-gradient(135deg, #2dcb11 0%, #2575fc 100%);
            border-radius: 10px;
            color: white;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        .header h1 {
            font-size: 28px;
            font-weight: 600;
        }

        /* 搜索表单美化 */
        .search-form {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
            margin-bottom: 25px;
        }

        .search-form fieldset {
            border: 1px solid #e1e5eb;
            border-radius: 8px;
            padding: 15px;
        }

        .search-form legend {
            font-weight: 600;
            color: #2c3e50;
            padding: 0 10px;
            font-size: 16px;
        }

        .form-row {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 15px;
        }

        .form-group {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-group label {
            font-weight: 500;
            color: #555;
            white-space: nowrap;
        }

        .form-control {
            padding: 10px 12px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 14px;
            transition: all 0.2s;
        }

        .form-control:focus {
            outline: none;
            border-color: #3b82f6;
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
        }

        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-primary {
            background-color: #3b82f6;
            color: white;
        }

        .btn-primary:hover {
            background-color: #2563eb;
        }

        .btn-secondary {
            background-color: #6b7280;
            color: white;
        }

        .btn-secondary:hover {
            background-color: #4b5563;
        }

        .btn-success {
            background-color: #10b981;
            color: white;
        }

        .btn-success:hover {
            background-color: #059669;
        }

        /* 新增按钮样式 */
        .add-btn {
            display: inline-block;
            margin-bottom: 20px;
            background-color: #10b981;
            color: white;
            padding: 12px 24px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 500;
            box-shadow: 0 2px 6px rgba(16, 185, 129, 0.3);
            transition: all 0.2s;
        }

        .add-btn:hover {
            background-color: #059669;
            box-shadow: 0 4px 10px rgba(16, 185, 129, 0.4);
            transform: translateY(-2px);
        }

        /* 表格美化 */
        .table-container {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background: linear-gradient(135deg, #2dcb11 0%, #2575fc 100%);
            color: white;
        }

        th {
            padding: 16px 12px;
            text-align: left;
            font-weight: 600;
        }

        tbody tr {
            border-bottom: 1px solid #e5e7eb;
            transition: background-color 0.2s;
        }

        tbody tr:nth-child(even) {
            background-color: #f9fafb;
        }

        tbody tr:hover {
            background-color: #f0f9ff;
        }

        td {
            padding: 14px 12px;
            color: #4b5563;
        }

        /* 状态标签样式 */
        .status-badge {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
        }

        .status-draft {
            background-color: #fef3c7;
            color: #92400e;
        }

        .status-published {
            background-color: #d1fae5;
            color: #065f46;
        }

        /* 操作按钮样式 */
        .action-links a {
            text-decoration: none;
            padding: 6px 12px;
            border-radius: 4px;
            font-size: 13px;
            margin-right: 5px;
            transition: all 0.2s;
        }

        .delete-link {
            background-color: #fee2e2;
            color: #b91c1c;
        }

        .delete-link:hover {
            background-color: #fecaca;
        }

        .edit-link {
            background-color: #dbeafe;
            color: #1d4ed8;
        }

        .edit-link:hover {
            background-color: #bfdbfe;
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .form-row {
                flex-direction: column;
                gap: 10px;
            }

            .form-group {
                width: 100%;
            }

            .form-control {
                flex: 1;
            }

            th, td {
                padding: 10px 8px;
                font-size: 14px;
            }
        }
    </style>
    <script type="text/javascript">
        function confirmDelete(){
            return confirm("确定要删除这篇文章吗？此操作不可恢复！");
        }
    </script>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>人工智能学部后台管理系统</h1>
            <p>文章管理</p>
        </div>

        <!-- 在现有按钮下方添加搜索表单 -->
        <form id="searchForm" class="search-form" onsubmit="searchArticles(event)">
            <fieldset>
                <legend>搜索文章</legend>
                <div class="form-row">
                    <div class="form-group">
                        <label for="searchTitle">标题:</label>
                        <input type="text" id="searchTitle" name="title" placeholder="输入标题关键词" class="form-control">
                    </div>

                    <div class="form-group">
                        <label for="searchCategory1">一级分类:</label>
                        <select id="searchCategory1" name="category_1" onchange="updateSearchCategory2()" class="form-control">
                            <option value="">全部分类</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="searchCategory2">二级分类:</label>
                        <select id="searchCategory2" name="category_2" class="form-control">
                            <option value="">全部子分类</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="searchStatus">状态:</label>
                        <select id="searchStatus" name="status" class="form-control">
                            <option value="">全部状态</option>
                            <option value="0">草稿</option>
                            <option value="1">发布</option>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <input type="submit" value="搜索" class="btn btn-primary">
                    <input type="button" onclick="resetSearch()" value="重置" class="btn btn-secondary">
                </div>
            </fieldset>
        </form>

        <a href="addArticle.jsp" class="add-btn">+ 新增文章</a>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>标题</th>
                        <th>一级分类</th>
                        <th>二级分类</th>
                        <th>发布时间</th>
                        <th>浏览次数</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody id="articleList"></tbody>
            </table>
        </div>
    </div>
</body>
<script src="../js/easyAjax.js"></script>
<script src="../js/tools.js"></script>
<script>
    window.onload = function () {
        getArticles();
    }

    function getArticles() {
        let data_ = [];
        simpleAJAX('GET', '../article.action/list')
            .then(data => {
                console.log(data);
                data_ = data;
                renderArticles(data_);
            })
            .catch(error => console.error(error));
    }

    // 在构建删除请求URL时
    function deleteArticle(id) {
        // 确保id参数是字符串类型
        console.log('Deleting article with ID:', id, 'Type:', typeof id);
        if (confirmDelete()) {
            simpleAJAX('GET', '../article.action/delete?id=' + encodeURIComponent(id))
                .then(data => {
                    alert(data);
                    getArticles();
                })
                .catch(error => console.error(error));
        }
    }

    // 修改原有渲染函数为独立函数，以便复用
    function renderArticles(data) {
        let temp = '';
        for (let i = 0; i < data.length; i++) {
            let article = data[i];
            temp += '<tr>';
            temp += '<td>' + article.title + '</td>';
            temp += '<td>' + changeCategory1(article.category_1) + '</td>';
            temp += '<td>' + changeCategory2(article.category_1, article.category_2) + '</td>';
            temp += '<td>' + changeTime(article.releaseTime) + '</td>';
            temp += '<td>' + article.viewCount + '</td>';
            temp += '<td><span class="status-badge ' + (article.status == 1 ? 'status-published' : 'status-draft') + '">' +
                   changeStatus(article.status) + '</span></td>';
            temp += '<td class="action-links">' +
                   '<a href="javascript:void(0)" onclick="deleteArticle(\'' + article.id + '\')" class="delete-link">删除</a>' +
                   '<a href="updateArticle.jsp?id=' + article.id.toString() + '" class="edit-link">修改</a>' +
                   '</td>';
            temp += '</tr>';
        }
        document.getElementById("articleList").innerHTML = temp;
    }
</script>

<script>
    // 在 main.jsp 中添加 categoryMap（用于搜索功能）
    const categoryMap = {
        1: {
            1: "学部简介",
            2: "学部领导",
            3: "学部机构"
        },
        2: {
            1: "师资概况",
            2: "知名学者",
            3: "兼职教师",
            4: "教师名录",
            5: "人才引进"
        },
        3: {
            1: "教务通知",
            2: "专业介绍",
            3: "培养方案",
            4: "毕业设计",
            5: "规章制度"
        },
        4: {
            1: "通知公告",
            2: "学位点介绍",
            3: "招生信息",
            4: "导师介绍"
        },
        5: {
            1: "科研动态",
            2: "科研平台",
            3: "科研团队",
            4: "科研成果",
            5: "学术讲座"
        },
        6: {
            1: "工会动态",
            2: "党建动态",
            3: "组织建设",
            4: "理论学习"
        },
        7: {
            1: "通知公告",
            2: "学工动态",
            3: "团学动态",
            4: "就业服务",
            5: "学生风采"
        },
        8: {
            1: "校友动态",
            2: "校友风采"
        },
        9: {
            1: "国际交流",
            2: "部企合作",
            3: "产教融合",
            4: "科普基地"
        },
        10: {
            1: "其他"
        }
    };

    // 添加搜索相关函数
    function searchArticles(event) {
        event.preventDefault(); // 阻止表单默认提交

        // 获取搜索条件
        const title = document.getElementById("searchTitle").value;
        const category1 = document.getElementById("searchCategory1").value;
        const category2 = document.getElementById("searchCategory2").value;
        const status = document.getElementById("searchStatus").value;

        // 构建查询参数
        let params = {};
        if (title) params.title = title;
        if (category1) params.category_1 = category1;
        if (category2) params.category_2 = category2;
        if (status !== "") params.status = status;

        // 发送搜索请求
        let queryString = new URLSearchParams(params).toString();
        let url = '../article.action/list';
        if (queryString) {
            url += '?' + queryString;
        }

        // 发送搜索请求
        simpleAJAX('GET', url)
            .then(data => {
                renderArticles(data); // 使用新的渲染函数
            })
            .catch(error => console.error(error));
    }

    // 重置搜索条件
    function resetSearch() {
        document.getElementById("searchForm").reset();
        document.getElementById("searchCategory2").innerHTML = '<option value="">全部子分类</option>';
        getArticles(); // 重新加载所有文章
    }

    // 搜索表单中的二级分类更新
    function updateSearchCategory2() {
        const category1Select = document.getElementById('searchCategory1');
        const category2Select = document.getElementById('searchCategory2');
        const selectedCategory1 = category1Select.value;

        // 清空二级分类选项
        category2Select.innerHTML = '<option value="">全部子分类</option>';

        // 填充二级分类选项
        if (selectedCategory1 && categoryMap[selectedCategory1]) {
            for (const key in categoryMap[selectedCategory1]) {
                const option = document.createElement('option');
                option.value = key;
                option.textContent = categoryMap[selectedCategory1][key];
                category2Select.appendChild(option);
            }
        }
    }

    // 初始化搜索表单的一级分类选项
    document.addEventListener('DOMContentLoaded', function() {
        const category1Select = document.getElementById('searchCategory1');

        // 填充一级分类选项
        for (const key in categoryMap) {
            const option = document.createElement('option');
            option.value = key;
            option.textContent = changeCategory1(parseInt(key));
            category1Select.appendChild(option);
        }
    });
</script>
</html>
