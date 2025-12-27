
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
    <title>Title</title>
    <style>
        .c1{
            background-color: lightgray;
        }
        tbody tr:hover{
            background-color: lightblue;
        }
    </style>
    <script type="text/javascript">
        function confirmDelete(){

            return confirm("确定要删除吗？");
        }
    </script>
</head>
<body>

<!-- 在现有按钮下方添加搜索表单 -->
<form id="searchForm" onsubmit="searchArticles(event)">
    <fieldset style="margin-bottom: 20px;">
        <legend>搜索文章</legend>
        <label for="searchTitle">标题:</label>
        <input type="text" id="searchTitle" name="title" placeholder="输入标题关键词">

        <label for="searchCategory1">一级分类:</label>
        <select id="searchCategory1" name="category_1" onchange="updateSearchCategory2()">
            <option value="">全部分类</option>
        </select>

        <label for="searchCategory2">二级分类:</label>
        <select id="searchCategory2" name="category_2">
            <option value="">全部子分类</option>
        </select>

        <label for="searchStatus">状态:</label>
        <select id="searchStatus" name="status">
            <option value="">全部状态</option>
            <option value="0">草稿</option>
            <option value="1">发布</option>
        </select>

        <input type="submit" value="搜索">
        <input type="button" onclick="resetSearch()" value="重置">
    </fieldset>
</form>


<button onclick="window.location.href='addArticle.jsp'">新增</button>

<table border="1" width="80%">
    <thead >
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
                let temp = '';
                //获取tbody标签
                let tbody = document.getElementById("articleList");
                let c = 1;
                for (let article of data_) {

                    if (c % 2 === 0) {
                        temp += '<tr class="c1">';
                    } else {
                        temp += '<tr>';
                    }
                    c++;
                    temp +=
                        '<td>' + article.title + '</td>' +
                        '<td>' + changeCategory1(article.category_1) + '</td>' +
                        '<td>' + changeCategory2(article.category_1,article.category_2) + '</td>' +
                        '<td>' + changeTime(article.releaseTime) + '</td>' +
                        '<td>' + article.viewCount + '</td>' +
                        '<td>' + changeStatus(article.status) + '</td>' +
                        '<td>' + // 确保在构建删除链接时不发生精度丢失
                        '<a href="javascript:void(0)" onclick="deleteArticle(\'' + article.id + '\')">删除  </a>' +
                        '<a href="updateArticle.jsp?id=' + article.id.toString() + '">修改</a>' +'</td>' +
                        '</tr>';
                }
                tbody.innerHTML = temp;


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
</script>


<script>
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

    // 修改原有渲染函数为独立函数，以便复用
    function renderArticles(data) {
        let temp = '';
        let c = 1;
        for (let article of data) {
            if (c % 2 === 0) {
                temp += '<tr class="c1">';
            } else {
                temp += '<tr>';
            }
            c++;
            temp +=
                '<td>' + article.title + '</td>' +
                '<td>' + changeCategory1(article.category_1) + '</td>' +
                '<td>' + changeCategory2(article.category_1, article.category_2) + '</td>' +
                '<td>' + changeTime(article.releaseTime) + '</td>' +
                '<td>' + article.viewCount + '</td>' +
                '<td>' + changeStatus(article.status) + '</td>' +
                '<td>' +
                '<a href="javascript:void(0)" onclick="deleteArticle(\'' + article.id + '\')">删除  </a>' +
                '<a href="updateArticle.jsp?id=' + article.id.toString() + '">修改</a>' + '</td>' +
                '</tr>';
        }
        document.getElementById("articleList").innerHTML = temp;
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
