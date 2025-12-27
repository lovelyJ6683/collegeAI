<%@ page import="com.lyj.service.ArticleService" %>
<%@ page import="com.lyj.service.impl.ArticleServiceImpl" %><%--
  Created by IntelliJ IDEA.
  User: 13791
  Date: 2025/11/28
  Time: 09:18
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<%
    String id=request.getParameter("id");
    ArticleService service=new ArticleServiceImpl();
    service.deleteById(Long.parseLong(id));
    response.sendRedirect("main.jsp");
%>
</body>
</html>
