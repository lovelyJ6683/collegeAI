<%--
  Created by IntelliJ IDEA.
  User: 13791
  Date: 2025/11/24
  Time: 16:26
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.lyj.pojo.Article" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>文章管理</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Microsoft YaHei', Arial, sans-serif;
            background-color: #f5f5f5;
            padding: 20px;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            padding: 20px;
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
        }
        .header h1 {
            color: #333;
            font-size: 24px;
        }
        .search-bar {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }
        .search-bar input {
            flex: 1;
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
        }
        .search-bar button {
            padding: 8px 16px;
            background: #007bff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
        }
        .search-bar button:hover {
            background: #0056b3;
        }
        .add-btn {
            padding: 10px 20px;
            background: #28a745;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            text-decoration: none;
            display: inline-block;
        }
        .add-btn:hover {
            background: #218838;
        }
        .article-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        .article-table th,
        .article-table td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }
        .article-table th {
            background-color: #f8f9fa;
            font-weight: 600;
            color: #333;
        }
        .article-table tr:hover {
            background-color: #f8f9fa;
        }
        .edit-btn {
            padding: 6px 12px;
            background: #ffc107;
            color: #212529;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 12px;
            text-decoration: none;
            display: inline-block;
        }
        .edit-btn:hover {
            background: #e0a800;
        }
        .category-badge {
            display: inline-block;
            padding: 4px 8px;
            background: #e9ecef;
            color: #495057;
            border-radius: 12px;
            font-size: 12px;
        }
        .no-data {
            text-align: center;
            padding: 40px;
            color: #6c757d;
        }
    </style>
</head>
<body>
<div class="container">
    <!-- 页面头部 -->
    <div class="header">
        <h1>文章管理</h1>
        <a href="../backend/addArticle.jsp" class="add-btn">添加文章</a>
    </div>

    <!-- 搜索栏 -->
    <div class="search-bar">
        <input type="text" id="searchInput" placeholder="搜索文章标题..." value="${param.keyword}">
        <button onclick="searchArticles()">搜索</button>
    </div>

    <!-- 文章表格 -->
    <table class="article-table">
        <thead>
        <tr>
            <th width="40%">文章标题</th>
            <th width="20%">文章分类</th>
            <th width="20%">发布时间</th>
            <th width="20%">操作</th>
        </tr>
        </thead>
        <tbody>
        <%
            // 从request中获取文章列表
            List<Article> articles = (List<Article>) request.getAttribute("articles");
            if (articles != null && !articles.isEmpty()) {
                for (Article article : articles) {
        %>
        <tr>
            <td><%= article.getTitle() %></td>
            <td>
                <span class="category-badge"><%= article.getCategory() %></span>
            </td>
            <td><%= article.getReleaseTime() %></td>
            <td>
                <a href="editArticle.jsp?id=<%= article.getId() %>" class="edit-btn">编辑</a>
            </td>
        </tr>
        <%
            }
        } else {
        %>
        <tr>
            <td colspan="4" class="no-data">暂无文章数据</td>
        </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>

<script>
    // 搜索函数
    function searchArticles() {
        var keyword = document.getElementById('searchInput').value;
        window.location.href = 'articleList?keyword=' + encodeURIComponent(keyword);
    }

    // 回车键搜索
    document.getElementById('searchInput').addEventListener('keypress', function(e) {
        if (e.key === 'Enter') {
            searchArticles();
        }
    });

    // 页面加载完成后焦点在搜索框
    window.onload = function() {
        document.getElementById('searchInput').focus();
    };
</script>
</body>
</html>