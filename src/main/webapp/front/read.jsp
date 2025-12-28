<%@ page import="com.lyj.service.ArticleService" %>
<%@ page import="com.lyj.service.impl.ArticleServiceImpl" %>
<%@ page import="com.lyj.pojo.Article" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>教务通知 - 上海电力大学人工智能学部</title>
  <style>
    /* ==================== */
    /* 复用主页的基础样式   */
    /* ==================== */
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: "Microsoft YaHei", Arial, sans-serif; background-color: #f4f4f4; color: #333; line-height: 1.6; }
    a { text-decoration: none; color: #333; transition: color 0.3s; }
    a:hover { color: #004098; }
    ul { list-style: none; }

    /* Header & Nav (与主页完全一致) */
    header { background-color: #fff; padding: 15px 0; border-bottom: 1px solid #ddd; }
    .header-content { width: 1200px; margin: 0 auto; display: flex; align-items: center; justify-content: space-between; }
    .logo h1 { color: #004098; font-size: 28px; font-weight: bold; }
    .logo span { font-size: 14px; color: #666; margin-left: 10px; }

    nav { background-color: #004098; color: #fff; }
    .nav-menu { width: 1200px; margin: 0 auto; display: flex; }
    .nav-menu > li { flex: 1; text-align: center; }
    .nav-menu > li > a { display: block; padding: 15px 0; color: #fff; font-size: 16px; font-weight: 500; }
    .nav-menu > li:hover { background-color: #00337a; }

    /* Footer (与主页完全一致) */
    footer { background-color: #2b2b2b; color: #ccc; padding: 40px 0; margin-top: 30px; font-size: 14px; }
    .footer-content { width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; }
    .footer-links a { color: #ccc; margin: 0 10px; }

    /* ==================== */
    /* 列表页专用样式      */
    /* ==================== */

    /* 内页顶部小 Banner */
    .sub-banner {
      width: 100%;
      height: 180px;
      /* 移除原来的背景色和渐变 */
      /* background-color: #004098; */
      /* background-image: linear-gradient(to right, #004098 0%, #0066cc 100%); */

      /* 添加背景图片相关属性 */
      background-size: cover;
      background-position: center;
      background-repeat: no-repeat;

      display: flex;
      align-items: center;
      justify-content: center;
      color: #fff;
      margin-bottom: 20px;
    }

    .sub-banner h2 { font-size: 36px; letter-spacing: 2px; }

    /* 主体布局容器：左右分栏 */
    .main-container {
      width: 1200px;
      margin: 0 auto 40px auto;
      display: flex;
      gap: 30px;
      min-height: 600px;
    }


    .sidebar-menu li {
      border-bottom: 1px solid #f0f0f0;
    }

    .sidebar-menu li a {
      display: block;
      padding: 15px 20px;
      font-size: 15px;
      position: relative;
    }


    /* --- 右侧内容区 --- */
    .content-area {
      flex: 1;
      background: #fff;
      padding: 20px 30px;
      border: 1px solid #e5e5e5;
    }

    /* 面包屑导航 */
    .breadcrumb {
      font-size: 14px;
      color: #666;
      padding-bottom: 15px;
      border-bottom: 1px solid #eee;
      margin-bottom: 20px;
    }
    .breadcrumb span { color: #004098; font-weight: bold; }

    /* 列表标题 */
    .page-title {
      font-size: 24px;
      color: #333;
      margin-bottom: 25px;
      font-weight: normal;
      border-left: 5px solid #004098;
      padding-left: 15px;
    }

    /* 文章列表 */
    .article-list {
      margin-bottom: 30px;
    }

    .article-list li {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 12px 0;
      border-bottom: 1px dashed #ddd;
      font-size: 15px;
    }

    .article-list li:hover {
      background-color: #fafafa;
    }

    .article-list li a {
      flex: 1;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
      padding-right: 20px;
    }

    .article-list li a::before {
      content: "▪";
      color: #ccc;
      margin-right: 10px;
      font-size: 18px;
      vertical-align: sub;
    }

    .article-list li:hover a::before {
      color: #004098;
    }

    .article-list li .date {
      color: #999;
      font-size: 14px;
      font-family: Arial, sans-serif;
      flex-shrink: 0;
    }

    /* 分页器 */
    .pagination {
      text-align: center;
      padding-top: 20px;
      border-top: 1px solid #eee;
    }

    .pagination a, .pagination span {
      display: inline-block;
      padding: 5px 12px;
      margin: 0 3px;
      border: 1px solid #ddd;
      color: #666;
      font-size: 13px;
    }

    .pagination a:hover {
      border-color: #004098;
      color: #004098;
    }

    .pagination .current {
      background-color: #004098;
      color: #fff;
      border-color: #004098;
    }

    .article-title {
      text-align: center; /* 标题居中 */
      width: 100%; /* 确保占据整行 */
    }

    .article-meta{
      text-align: center; /* 标题居中 */
    }

    .dropdown {
      position: relative;
    }

    .dropdown .sub-menu {
      position: absolute;
      top: 100%;
      left: 0;
      background-color: #00337a;
      min-width: 180px;
      opacity: 0;
      visibility: hidden;
      transition: opacity 0.3s, visibility 0.3s;
      z-index: 1000;
    }

    .dropdown:hover .sub-menu {
      opacity: 1;
      visibility: visible;
    }

    .sub-menu li {
      width: 100%;
      border-bottom: 1px solid #002a69;
    }

    .sub-menu li:last-child {
      border-bottom: none;
    }

    .sub-menu a {
      display: block;
      padding: 12px 20px;
      color: #fff;
      font-size: 14px;
      transition: background-color 0.3s;
    }

    .sub-menu a:hover {
      background-color: #002a69;
    }



    /* 响应式适配 */
    @media (max-width: 1200px) {
      .header-content, .nav-menu, .main-container, .footer-content { width: 95%; }
      .main-container { flex-direction: column; }
      .sidebar { width: 100%; margin-bottom: 20px; }
    }

  </style>
</head>
<body>

<header>
  <div class="header-content">
    <div class="logo">
      <h1>上海电力大学人工智能学部 <span>Faculty of Artificial Intelligence, SHIEP</span></h1>
    </div>
  </div>
</header>

<nav>
  <ul class="nav-menu">
    <li><a href="../front/frontTest2.html">学部首页</a></li>
    <li class="dropdown">
      <a href="../front/xbjs.jsp">学部概况</a>
      <ul class="sub-menu">
        <li><a href="../front/xbjs.jsp">学部简介</a></li>
        <li><a href="../front/xbld.jsp">学部领导</a></li>
        <li><a href="../front/xbjg.jsp">学部机构</a></li>
      </ul>
    </li>
    <li class="dropdown">
      <a href="../front/szgk.jsp">师资队伍</a>
      <ul class="sub-menu">
        <li><a href="../front/szgk.jsp">师资概况</a></li>
        <li><a href="../front/zmxz.jsp">知名学者</a></li>
        <li><a href="../front/jzjs.jsp">兼职教师</a></li>
        <li><a href="../front/jsml.jsp">教师名录</a></li>
        <li><a href="../front/rcyj.jsp">人才引进</a></li>
      </ul>
    </li>
    <li class="dropdown">
      <a href="../front/jwtz.jsp">本科教学</a>
      <ul class="sub-menu">
        <li><a href="../front/jwtz.jsp">教务通知</a></li>
        <li><a href="../front/zyjs.jsp">专业介绍</a></li>
        <li><a href="../front/pyfa.jsp">培养方案</a></li>
        <li><a href="../front/bysj.jsp">毕业设计</a></li>
        <li><a href="../front/gzzd.jsp">规章制度</a></li>
      </ul>
    </li>
    <li class="dropdown">
      <a href="yzspy.jsp">研究生培养</a>
      <ul class="sub-menu">
        <li><a href="../front/tzgg.jsp">通知公告</a></li>
        <li><a href="../front/xwdjs.jsp">学位点介绍</a></li>
        <li><a href="../front/zsxx.jsp">招生信息</a></li>
        <li><a href="../front/dsjs.jsp">导师介绍</a></li>
      </ul>
    </li>
    <li class="dropdown">
      <a href="../front/kydt.jsp">科学研究</a>
      <ul class="sub-menu">
        <li><a href="../front/kydt.jsp">科研动态</a></li>
        <li><a href="../front/kypt.jsp">科研平台</a></li>
        <li><a href="../front/kytd.jsp">科研团队</a></li>
        <li><a href="../front/kycg.jsp">科研成果</a></li>
        <li><a href="../front/xsjz.jsp">学术讲座</a></li>
      </ul>
    </li>
    <li class="dropdown">
      <a href="../front/ghdt.jsp">党群园地</a>
      <ul class="sub-menu">
        <li><a href="../front/ghdt.jsp">工会动态</a></li>
        <li><a href="../front/djdt.jsp">党建动态</a></li>
        <li><a href="../front/zzjs.jsp">组织建设</a></li>
        <li><a href="../front/llxx.jsp">理论学习</a></li>
      </ul>
    </li>
    <li class="dropdown">
      <a href="../front/tzgg.jsp">学生工作</a>
      <ul class="sub-menu">
        <li><a href="../front/tzgg.jsp">通知公告</a></li>
        <li><a href="../front/xgdt.jsp">学工动态</a></li>
        <li><a href="../front/txzt.jsp">团学动态</a></li>
        <li><a href="../front/jyfw.jsp">就业服务</a></li>
        <li><a href="../front/xsfc.jsp">学生风采</a></li>
      </ul>
    </li>
    <li class="dropdown">
      <a href="../front/xydt.jsp">校友工作</a>
      <ul class="sub-menu">
        <li><a href="../front/xydt.jsp">校友动态</a></li>
        <li><a href="../front/xyfc.jsp">校友风采</a></li>
      </ul>
    </li>
    <li class="dropdown">
      <a href="../front/gjjl.jsp">交流合作</a>
      <ul class="sub-menu">
        <li><a href="../front/gjjl.jsp">国际交流</a></li>
        <li><a href="../front/qbhz.jsp">部企合作</a></li>
        <li><a href="../front/cjrh.jsp">产教融合</a></li>
        <li><a href="../front/kpjd.jsp">科普基地</a></li>
      </ul>
    </li>
  </ul>

</nav>

<div class="sub-banner" style="background-image: url('../image/list.jpg');">
  <h2>上海电力大学人工智能学部</h2>
</div>

<div class="main-container">



  <main class="content-area">
    <h1 class="article-title" style="">${article.title}</h1>

    <div class="article-meta">
      <span class="publish-date">发布日期：<fmt:formatDate value="${article.releaseTime}" pattern="yyyy年MM月dd日"/>&nbsp;&nbsp; 浏览次数：${article.viewCount}</span>

    </div>



    <div class="article-content">
      ${article.content}
    </div>
  </main>
</div>

<footer>
  <div class="footer-content">
    <div class="footer-info">
      <p>20231705刘宇杰 Java EE 大作业</p>
      <p>地址：上海市浦东新区临港沪城环路1851号电计楼</p>
    </div>
    <div class="footer-links">
      <p>快速导航：</p>
      <a href="https://jsjxy.shiep.edu.cn/">计算机学院(原)</a>
      <a href="https://zdhxy.shiep.edu.cn/">自动化学院(原)</a>
      <a href="https://dxxy.shiep.edu.cn/">电信学院(原)</a>
    </div>
  </div>
</footer>

</body>
<script>
  // 格式化日期的函数
  function formatDate(dateString) {
    if (!dateString) return '';
    const date = new Date(dateString);
    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    return `${year}-${month}-${day}`;
  }
</script>
</html>