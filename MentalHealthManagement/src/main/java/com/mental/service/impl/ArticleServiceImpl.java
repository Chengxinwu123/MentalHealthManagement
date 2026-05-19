package com.mental.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.mental.entity.Article;
import com.mental.mapper.ArticleMapper;
import com.mental.service.ArticleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

@Service
public class ArticleServiceImpl implements ArticleService {

    @Autowired
    private ArticleMapper articleMapper;

    @Override
    public List<Article> listPublished() {
        QueryWrapper<Article> wrapper = new QueryWrapper<>();
        wrapper.eq("status", 1).orderByDesc("publish_time");
        return articleMapper.selectList(wrapper);
    }

    @Override
    public Article getById(Integer id) {
        return articleMapper.selectById(id);
    }

    @Override
    public List<Article> listAll() {
        QueryWrapper<Article> wrapper = new QueryWrapper<>();
        wrapper.orderByDesc("publish_time");
        return articleMapper.selectList(wrapper);
    }

    @Override
    public boolean save(Article article) {
        if (article.getPublishTime() == null) {
            article.setPublishTime(new Date());
        }
        if (article.getStatus() == null) {
            article.setStatus(1);
        }
        return articleMapper.insert(article) > 0;
    }

    @Override
    public boolean update(Article article) {
        return articleMapper.updateById(article) > 0;
    }

    @Override
    public boolean deleteById(Integer id) {
        return articleMapper.deleteById(id) > 0;
    }
}