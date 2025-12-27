package com.lyj.service;

import com.lyj.pojo.Article;

import java.util.List;

public interface ArticleService {

    List<Article> selectAll();

    List<Article> list();

    List<Article> listByCondition(Article article);

    List<Article> limitList(Article article,Integer limit);


    void deleteById(Long id);

    Article selectById(Long id);

    void update(Article article);

    void add(Article article);
}
