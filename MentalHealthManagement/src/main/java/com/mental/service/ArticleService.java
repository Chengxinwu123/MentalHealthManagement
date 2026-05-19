package com.mental.service;

import com.mental.entity.Article;

import java.util.List;

public interface ArticleService {

    List<Article> listPublished();

    Article getById(Integer id);

    List<Article> listAll();

    boolean save(Article article);

    boolean update(Article article);

    boolean deleteById(Integer id);
}