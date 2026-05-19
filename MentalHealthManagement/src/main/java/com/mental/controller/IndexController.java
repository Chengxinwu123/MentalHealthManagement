package com.mental.controller;

import com.mental.entity.Article;
import com.mental.entity.Expert;
import com.mental.service.ArticleService;
import com.mental.service.ExpertService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class IndexController {

    @Autowired
    private ArticleService articleService;

    @Autowired
    private ExpertService expertService;

    @GetMapping("/index")
    public String index(Model model) {
        List<Article> articles = articleService.listPublished();
        List<Expert> experts = expertService.listAvailable();
        model.addAttribute("articles", articles);
        model.addAttribute("experts", experts);
        return "index";
    }
}