package com.lyj.mapper;

import com.lyj.pojo.Article;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface ArticleMapper {

    List<Article> selectAll();

    List<Article> list();

    List<Article> selectByCondition(Article article);

    List<Article> limitList(@Param("article") Article article, @Param("limit") Integer limit);

    Integer deleteById(@Param("id") Long id);

    Article selectById(@Param("id") Long id);

    Integer update( Article article);

    void add(Article article);
}
