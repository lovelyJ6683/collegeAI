package com.lyj.servlet;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.serializer.SerializeConfig;
import com.alibaba.fastjson.serializer.SimpleDateFormatSerializer;
import com.lyj.pojo.Article;
import com.lyj.service.ArticleService;
import com.lyj.service.impl.ArticleServiceImpl;
import com.lyj.util.SnowflakeIdGenerator;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Objects;

@WebServlet("/article.action/*")
public class ArticleServlet extends BaseServlet{

    private ArticleService service=new ArticleServiceImpl();

//    public void list(HttpServletRequest req, HttpServletResponse resp) throws IOException {
//        List<Article> articles=service.list();
//        String jsonString= JSON.toJSONString(articles);
//        resp.setContentType("application/json;charset=utf-8");
//        resp.getWriter().write(jsonString);
//    }


   public void list(HttpServletRequest req, HttpServletResponse resp) throws IOException {
    // 获取查询参数
    String title = req.getParameter("title");
    String category1Str = req.getParameter("category_1");
    String category2Str = req.getParameter("category_2");
    String statusStr = req.getParameter("status");
    String limitStr = req.getParameter("limit"); // 添加 limit 参数

    // 构造查询条件
    Article queryArticle = new Article();
    if (title != null && !title.trim().isEmpty()) {
        queryArticle.setTitle(title);
    }
    if (category1Str != null && !category1Str.trim().isEmpty()) {
        queryArticle.setCategory_1(Integer.parseInt(category1Str));
    }
    if (category2Str != null && !category2Str.trim().isEmpty()) {
        queryArticle.setCategory_2(Integer.parseInt(category2Str));
    }
    if (statusStr != null && !statusStr.trim().isEmpty()) {
        queryArticle.setStatus(Integer.parseInt(statusStr));
    }

    // 调用service进行条件查询
    List<Article> articles = service.listByCondition(queryArticle);



    String jsonString = JSON.toJSONString(articles);
    resp.setContentType("application/json;charset=utf-8");
    resp.getWriter().write(jsonString);
}


public void limitList(HttpServletRequest req, HttpServletResponse resp) throws IOException {
    System.out.println("ArticleServlet.limitList()");
    // 获取查询参数
    String title = req.getParameter("title");
    String category1Str = req.getParameter("category_1");
    String category2Str = req.getParameter("category_2");
    String statusStr = req.getParameter("status");
    String limitStr = req.getParameter("limit");

    // 构造查询条件
    Article queryArticle = new Article();
    if (title != null && !title.trim().isEmpty()) {
        queryArticle.setTitle(title);
    }
    if (category1Str != null && !category1Str.trim().isEmpty()) {
        queryArticle.setCategory_1(Integer.parseInt(category1Str));
    }
    if (category2Str != null && !category2Str.trim().isEmpty()) {
        queryArticle.setCategory_2(Integer.parseInt(category2Str));
    }
    if (statusStr != null && !statusStr.trim().isEmpty()) {
        queryArticle.setStatus(Integer.parseInt(statusStr));
    }

    // 解析 limit 参数
    Integer limit = null;
    if (limitStr != null && !limitStr.trim().isEmpty()) {
        try {
            limit = Integer.parseInt(limitStr);
        } catch (NumberFormatException e) {
            System.err.println("Invalid limit parameter: " + limitStr);
        }
    }

    // 调用 service 进行带 limit 的条件查询，按发布时间倒序排列
    List<Article> articles = service.limitList(queryArticle, limit);

    String jsonString = JSON.toJSONString(articles);
    resp.setContentType("application/json;charset=utf-8");
    resp.getWriter().write(jsonString);
}



    public void delete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Long id=Long.parseLong(req.getParameter("id"));
        service.deleteById(id);
        resp.setContentType("text/plain;charset=utf-8");
        resp.setStatus(HttpServletResponse.SC_OK);
        resp.getWriter().write("删除成功");

    }

    public String selectById(HttpServletRequest req, HttpServletResponse resp){
        Long id=Long.parseLong(req.getParameter("id"));
        Article article=service.selectById(id);
        req.setAttribute("article",article);
        return "article/update.jsp";
    }

    public void update(HttpServletRequest req, HttpServletResponse resp) throws IOException {
    try {
        System.out.println("ArticleServlet.update()");
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/plain;charset=UTF-8");
        Map<String, String[]> parameterMap = req.getParameterMap();
        for (Map.Entry<String, String[]> entry : parameterMap.entrySet()) {
            System.out.println(entry.getKey() + ": " + Arrays.toString(entry.getValue()));
        }


        // 参数校验
        String idStr = req.getParameter("id");
        String title = req.getParameter("title");
        String content = req.getParameter("content");
        String category1Str = req.getParameter("category_1");
        String category2Str = req.getParameter("category_2");
        String statusStr = req.getParameter("status");

        System.out.println("id:" + idStr);
        if (idStr == null || idStr.trim().isEmpty()) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID不能为空");
            return;
        }

        Article article = new Article();
        article.setId(Long.parseLong(idStr));

        if (title != null) article.setTitle(title);
        if (content != null) article.setContent(content);
        if (category1Str != null && !category1Str.isEmpty()) {
            article.setCategory_1(Integer.parseInt(category1Str));
        }
        if (category2Str != null && !category2Str.isEmpty()) {
            article.setCategory_2(Integer.parseInt(category2Str));
        }
        if (statusStr != null && !statusStr.isEmpty()) {
            article.setStatus(Integer.parseInt(statusStr));
        }

        if (Objects.equals(statusStr, "1")){
            article.setReleaseTime(new java.util.Date());
        }
        else article.setReleaseTime(null);

        System.out.println("article:" + article.toString());
        service.update(article);

        resp.setContentType("text/plain;charset=utf-8");
        resp.setStatus(HttpServletResponse.SC_OK);
        resp.getWriter().write("更新成功");

    } catch (NumberFormatException e) {
        resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "参数格式错误");
    } catch (Exception e) {
        resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "更新失败");
    }
}


public void add(HttpServletRequest req, HttpServletResponse resp) throws IOException {
    try {
        System.out.println("ArticleServlet.add()");
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/plain;charset=UTF-8");

        // 参数获取
        String title = req.getParameter("title");
        String content = req.getParameter("content");
        String category1Str = req.getParameter("category_1");
        String category2Str = req.getParameter("category_2");
        String statusStr = req.getParameter("status");

        // 参数校验
        if (title == null || title.trim().isEmpty()) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "标题不能为空");
            return;
        }

        if (content == null || content.trim().isEmpty()) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "内容不能为空");
            return;
        }

        if (category1Str == null || category1Str.trim().isEmpty()) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "一级分类不能为空");
            return;
        }

        if (category2Str == null || category2Str.trim().isEmpty()) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "二级分类不能为空");
            return;
        }

        if (statusStr == null || statusStr.trim().isEmpty()) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "状态不能为空");
            return;
        }

        // 构造 Article 对象
        Article article = new Article();
        article.setTitle(title);
        article.setContent(content);
        article.setCategory_1(Integer.parseInt(category1Str));
        article.setCategory_2(Integer.parseInt(category2Str));
        article.setStatus(Integer.parseInt(statusStr));

        article.setViewCount(0L);
        // 如果状态为发布(1)，则设置发布时间
        if (Objects.equals(statusStr, "1")) {
            article.setReleaseTime(new java.util.Date());
        } else {
            article.setReleaseTime(null);
        }

        SnowflakeIdGenerator idWorker = new SnowflakeIdGenerator(1, 1);

        article.setId(idWorker.nextId());

        // 调用 service 添加文章
        service.add(article);

        resp.setContentType("text/plain;charset=utf-8");
        resp.setStatus(HttpServletResponse.SC_OK);
        resp.getWriter().write("添加成功");

    } catch (NumberFormatException e) {
        resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "参数格式错误");
    } catch (Exception e) {
        e.printStackTrace();
        resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "添加失败");
    }
}


public void read(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
       Long id=Long.parseLong(req.getParameter("id"));
       Article article=service.selectById(id);

       article.setViewCount(article.getViewCount()+1);
       service.update(article);
       req.setAttribute("article",article);
       req.getRequestDispatcher("../front/read.jsp").forward(req,resp);
}


}
