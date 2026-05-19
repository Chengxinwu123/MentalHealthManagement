package com.mental.controller;

import com.mental.entity.Article;
import com.mental.service.ArticleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;

@Controller
@RequestMapping("/article")
public class ArticleController {

    @Autowired
    private ArticleService articleService;

    @GetMapping("/list")
    public String list(Model model) {
        List<Article> articles = articleService.listPublished();
        model.addAttribute("articles", articles);
        return "article/list";
    }

    @GetMapping("/detail/{id}")
    public String detail(@PathVariable Integer id, Model model) {
        Article article = articleService.getById(id);
        if (article == null) {
            return "redirect:/article/list";
        }
        model.addAttribute("article", article);
        return "article/detail";
    }
}