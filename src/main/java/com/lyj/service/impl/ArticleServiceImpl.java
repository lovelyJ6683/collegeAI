package com.lyj.service.impl;

import com.lyj.mapper.ArticleMapper;
import com.lyj.pojo.Article;
import com.lyj.service.ArticleService;
import com.lyj.util.SqlSessionFactoryUtils;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;

import java.util.List;

public class ArticleServiceImpl implements ArticleService {

    SqlSessionFactory factory=  SqlSessionFactoryUtils.getSqlSessionFactory();

    @Override
    public List<Article> selectAll() {
        SqlSession sqlSession= factory.openSession();
        ArticleMapper mapper=sqlSession.getMapper(ArticleMapper.class);
        List<Article> articles=mapper.selectAll();
        sqlSession.close();
        return articles;
    }

    @Override
    public List<Article> list() {
        SqlSession sqlSession= factory.openSession();
        ArticleMapper mapper=sqlSession.getMapper(ArticleMapper.class);
        List<Article> articles=mapper.list();
        sqlSession.close();
        return articles;
    }

    @Override
    public List<Article> listByCondition(Article article) {
        SqlSession sqlSession = factory.openSession();
        ArticleMapper mapper = sqlSession.getMapper(ArticleMapper.class);
        List<Article> articles = mapper.selectByCondition(article);
        sqlSession.close();
        return articles;
}

@Override
public List<Article> limitList(Article article,Integer limit) {
        SqlSession sqlSession = factory.openSession();

        ArticleMapper mapper = sqlSession.getMapper(ArticleMapper.class);

        List<Article> articles = mapper.limitList(article, limit);

        System.out.println(articles);

        sqlSession.close();

        return articles;

}



    @Override
    public void deleteById(Long id) {
        System.out.println("ArticleServiceImpl.deleteById()");
        SqlSession sqlSession= factory.openSession();
        ArticleMapper mapper=sqlSession.getMapper(ArticleMapper.class);
        mapper.deleteById(id);
        sqlSession.commit();
        sqlSession.close();
        return;
    }

    @Override
    public Article selectById(Long id) {
        System.out.println("ArticleServiceImpl.selectById()");
        SqlSession sqlSession= factory.openSession();
        ArticleMapper mapper=sqlSession.getMapper(ArticleMapper.class);
        Article article=mapper.selectById(id);
        sqlSession.commit();
        sqlSession.close();
        return  article;
    }

    @Override
    public void update(Article article) {
        System.out.println("ArticleServiceImpl.update()");
        SqlSession sqlSession= factory.openSession();
        ArticleMapper mapper=sqlSession.getMapper(ArticleMapper.class);
        mapper.update(article);
        sqlSession.commit();
        sqlSession.close();
        return;
    }

    @Override
    public void add(Article article) {
        System.out.println("ArticleServiceImpl.add()");
        SqlSession sqlSession= factory.openSession();
        ArticleMapper mapper=sqlSession.getMapper(ArticleMapper.class);
        mapper.add(article);
        sqlSession.commit();
        sqlSession.close();
        return;
    }

}
