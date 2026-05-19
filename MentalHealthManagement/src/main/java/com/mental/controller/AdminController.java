package com.mental.controller;

import com.mental.entity.*;
import com.mental.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.util.*;
import org.springframework.web.multipart.MultipartFile;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private UserService userService;
    @Autowired
    private ArticleService articleService;
    @Autowired
    private ExpertService expertService;
    @Autowired
    private ExpertOrderService expertOrderService;
    @Autowired
    private TestQuestionService testQuestionService;
    @Autowired
    private UserTestScoreService userTestScoreService;

    private boolean isAdmin(HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        return user != null && user.getIsAdmin() == 1;
    }

    @GetMapping("/index")
    public String index() {
        return "admin/index";
    }

    @PostMapping("/upload")
    @ResponseBody
    public Map<String, Object> upload(@RequestParam("file") MultipartFile file,
                                      @RequestParam(defaultValue = "article") String type,
                                      HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        if (!isAdmin(session)) {
            result.put("success", false);
            result.put("msg", "请先登录");
            return result;
        }
        if (file.isEmpty()) {
            result.put("success", false);
            result.put("msg", "请选择文件");
            return result;
        }
        String originalFilename = file.getOriginalFilename();
        String suffix = originalFilename.substring(originalFilename.lastIndexOf(".")).toLowerCase();
        if (!Arrays.asList(".jpg", ".jpeg", ".png", ".gif", ".bmp", ".webp").contains(suffix)) {
            result.put("success", false);
            result.put("msg", "只支持图片格式文件");
            return result;
        }
        String fileName = UUID.randomUUID().toString() + suffix;
        String savePath = session.getServletContext().getRealPath("/uploads/" + type + "/");
        java.io.File dir = new java.io.File(savePath);
        if (!dir.exists()) dir.mkdirs();
        try {
            file.transferTo(new java.io.File(savePath + fileName));
            String imgUrl = "/uploads/" + type + "/" + fileName;
            result.put("success", true);
            result.put("url", imgUrl);
        } catch (java.io.IOException e) {
            result.put("success", false);
            result.put("msg", "上传失败");
        }
        return result;
    }

    // ==================== 用户管理 ====================
    @GetMapping("/users")
    public String userList(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/user/login";
        model.addAttribute("users", userService.listAllStudents());
        return "admin/users";
    }

    @GetMapping("/user/add")
    public String userAddPage(HttpSession session) {
        if (!isAdmin(session)) return "redirect:/user/login";
        return "admin/userForm";
    }

    @PostMapping("/user/save")
    public String userSave(@RequestParam String phone, @RequestParam String username,
                           @RequestParam String password, @RequestParam(required = false) String nickname,
                           @RequestParam(required = false) String school, @RequestParam(required = false) String email,
                           HttpSession session, RedirectAttributes ra) {
        if (!isAdmin(session)) return "redirect:/user/login";
        User user = new User();
        user.setPhone(phone);
        user.setUsername(username);
        user.setPassword(password);
        user.setNickname(nickname);
        user.setSchool(school);
        user.setEmail(email);
        if (userService.register(user)) {
            ra.addFlashAttribute("msg", "添加成功");
        } else {
            ra.addFlashAttribute("msg", "手机号已存在");
        }
        return "redirect:/admin/users";
    }

    @GetMapping("/user/edit/{id}")
    public String userEditPage(@PathVariable Integer id, HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/user/login";
        model.addAttribute("user", userService.getById(id));
        return "admin/userEdit";
    }

    @PostMapping("/user/update")
    public String userUpdate(@RequestParam Integer id, @RequestParam String phone,
                             @RequestParam String username, @RequestParam(required = false) String nickname,
                             @RequestParam(required = false) String school, @RequestParam(required = false) String email,
                             HttpSession session, RedirectAttributes ra) {
        if (!isAdmin(session)) return "redirect:/user/login";
        User user = new User();
        user.setId(id);
        user.setPhone(phone);
        user.setUsername(username);
        user.setNickname(nickname);
        user.setSchool(school);
        user.setEmail(email);
        userService.adminUpdate(user);
        ra.addFlashAttribute("msg", "修改成功");
        return "redirect:/admin/users";
    }

    @PostMapping("/user/resetPwd")
    @ResponseBody
    public Map<String, Object> userResetPwd(@RequestParam Integer id, @RequestParam String newPassword, HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        if (!isAdmin(session)) { result.put("success", false); return result; }
        result.put("success", userService.adminResetPassword(id, newPassword));
        return result;
    }

    @PostMapping("/user/delete")
    @ResponseBody
    public Map<String, Object> userDelete(@RequestParam Integer id, HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        if (!isAdmin(session)) { result.put("success", false); return result; }
        result.put("success", userService.deleteById(id));
        return result;
    }

    // ==================== 文章管理 ====================
    @GetMapping("/articles")
    public String articleList(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/user/login";
        model.addAttribute("articles", articleService.listAll());
        return "admin/articles";
    }

    @GetMapping("/article/add")
    public String articleAddPage(HttpSession session) {
        if (!isAdmin(session)) return "redirect:/user/login";
        return "admin/articleForm";
    }

    @PostMapping("/article/save")
    public String articleSave(@RequestParam String articleTitle, @RequestParam String articleContent,
                              @RequestParam(required = false) String articleImg,
                              @RequestParam(required = false) Integer status,
                              HttpSession session, RedirectAttributes ra) {
        if (!isAdmin(session)) return "redirect:/user/login";
        Article article = new Article();
        article.setArticleTitle(articleTitle);
        article.setArticleContent(articleContent);
        article.setArticleImg(articleImg);
        article.setStatus(status != null ? status : 1);
        articleService.save(article);
        ra.addFlashAttribute("msg", "添加成功");
        return "redirect:/admin/articles";
    }

    @GetMapping("/article/edit/{id}")
    public String articleEditPage(@PathVariable Integer id, HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/user/login";
        model.addAttribute("article", articleService.getById(id));
        return "admin/articleEdit";
    }

    @PostMapping("/article/update")
    public String articleUpdate(@RequestParam Integer id, @RequestParam String articleTitle,
                                @RequestParam String articleContent, @RequestParam(required = false) String articleImg,
                                @RequestParam(required = false) Integer status,
                                HttpSession session, RedirectAttributes ra) {
        if (!isAdmin(session)) return "redirect:/user/login";
        Article article = new Article();
        article.setId(id);
        article.setArticleTitle(articleTitle);
        article.setArticleContent(articleContent);
        article.setArticleImg(articleImg);
        article.setStatus(status != null ? status : 1);
        articleService.update(article);
        ra.addFlashAttribute("msg", "修改成功");
        return "redirect:/admin/articles";
    }

    @PostMapping("/article/delete")
    @ResponseBody
    public Map<String, Object> articleDelete(@RequestParam Integer id, HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        if (!isAdmin(session)) { result.put("success", false); return result; }
        result.put("success", articleService.deleteById(id));
        return result;
    }

    // ==================== 专家管理 ====================
    @GetMapping("/experts")
    public String expertList(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/user/login";
        model.addAttribute("experts", expertService.listAll());
        return "admin/experts";
    }

    @GetMapping("/expert/add")
    public String expertAddPage(HttpSession session) {
        if (!isAdmin(session)) return "redirect:/user/login";
        return "admin/expertForm";
    }

    @PostMapping("/expert/save")
    public String expertSave(@RequestParam String expertName, @RequestParam(required = false) String expertTitle,
                             @RequestParam(required = false) String expertIntro, @RequestParam(required = false) String expertField,
                             @RequestParam(required = false) String expertPhone, @RequestParam(required = false) String expertAvatar,
                             @RequestParam(required = false) Integer status,
                             HttpSession session, RedirectAttributes ra) {
        if (!isAdmin(session)) return "redirect:/user/login";
        Expert expert = new Expert();
        expert.setExpertName(expertName);
        expert.setExpertTitle(expertTitle);
        expert.setExpertIntro(expertIntro);
        expert.setExpertField(expertField);
        expert.setExpertPhone(expertPhone);
        expert.setExpertAvatar(expertAvatar);
        expert.setStatus(status != null ? status : 1);
        expertService.save(expert);
        ra.addFlashAttribute("msg", "添加成功");
        return "redirect:/admin/experts";
    }

    @GetMapping("/expert/edit/{id}")
    public String expertEditPage(@PathVariable Integer id, HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/user/login";
        model.addAttribute("expert", expertService.getById(id));
        return "admin/expertEdit";
    }

    @PostMapping("/expert/update")
    public String expertUpdate(@RequestParam Integer id, @RequestParam String expertName,
                               @RequestParam(required = false) String expertTitle, @RequestParam(required = false) String expertIntro,
                               @RequestParam(required = false) String expertField, @RequestParam(required = false) String expertPhone,
                               @RequestParam(required = false) String expertAvatar, @RequestParam(required = false) Integer status,
                               HttpSession session, RedirectAttributes ra) {
        if (!isAdmin(session)) return "redirect:/user/login";
        Expert expert = new Expert();
        expert.setId(id);
        expert.setExpertName(expertName);
        expert.setExpertTitle(expertTitle);
        expert.setExpertIntro(expertIntro);
        expert.setExpertField(expertField);
        expert.setExpertPhone(expertPhone);
        expert.setExpertAvatar(expertAvatar);
        expert.setStatus(status != null ? status : 1);
        expertService.update(expert);
        ra.addFlashAttribute("msg", "修改成功");
        return "redirect:/admin/experts";
    }

    @PostMapping("/expert/delete")
    @ResponseBody
    public Map<String, Object> expertDelete(@RequestParam Integer id, HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        if (!isAdmin(session)) { result.put("success", false); return result; }
        result.put("success", expertService.deleteById(id));
        return result;
    }

    // ==================== 预约管理 ====================
    @GetMapping("/orders")
    public String orderList(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/user/login";
        model.addAttribute("orders", expertOrderService.listAll());
        return "admin/orders";
    }

    @PostMapping("/order/status")
    @ResponseBody
    public Map<String, Object> orderStatus(@RequestParam Integer orderId, @RequestParam Integer status, HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        if (!isAdmin(session)) { result.put("success", false); return result; }
        result.put("success", expertOrderService.updateStatus(orderId, status));
        return result;
    }

    // ==================== 题库管理 ====================
    @GetMapping("/questions")
    public String questionList(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/user/login";
        model.addAttribute("questions", testQuestionService.listAll());
        return "admin/questions";
    }

    @GetMapping("/question/add")
    public String questionAddPage(HttpSession session) {
        if (!isAdmin(session)) return "redirect:/user/login";
        return "admin/questionForm";
    }

    @PostMapping("/question/save")
    public String questionSave(@RequestParam Integer questionNo, @RequestParam String questionContent,
                               @RequestParam String optionA, @RequestParam String optionB,
                               @RequestParam String optionC, @RequestParam String optionD,
                               @RequestParam String rightAnswer, @RequestParam Integer questionScore,
                               HttpSession session, RedirectAttributes ra) {
        if (!isAdmin(session)) return "redirect:/user/login";
        TestQuestion q = new TestQuestion();
        q.setQuestionNo(questionNo);
        q.setQuestionContent(questionContent);
        q.setOptionA(optionA);
        q.setOptionB(optionB);
        q.setOptionC(optionC);
        q.setOptionD(optionD);
        q.setRightAnswer(rightAnswer);
        q.setQuestionScore(questionScore);
        testQuestionService.save(q);
        ra.addFlashAttribute("msg", "添加成功");
        return "redirect:/admin/questions";
    }

    @GetMapping("/question/edit/{id}")
    public String questionEditPage(@PathVariable Integer id, HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/user/login";
        model.addAttribute("question", testQuestionService.getById(id));
        return "admin/questionEdit";
    }

    @PostMapping("/question/update")
    public String questionUpdate(@RequestParam Integer id, @RequestParam Integer questionNo,
                                 @RequestParam String questionContent, @RequestParam String optionA,
                                 @RequestParam String optionB, @RequestParam String optionC,
                                 @RequestParam String optionD, @RequestParam String rightAnswer,
                                 @RequestParam Integer questionScore,
                                 HttpSession session, RedirectAttributes ra) {
        if (!isAdmin(session)) return "redirect:/user/login";
        TestQuestion q = new TestQuestion();
        q.setId(id);
        q.setQuestionNo(questionNo);
        q.setQuestionContent(questionContent);
        q.setOptionA(optionA);
        q.setOptionB(optionB);
        q.setOptionC(optionC);
        q.setOptionD(optionD);
        q.setRightAnswer(rightAnswer);
        q.setQuestionScore(questionScore);
        testQuestionService.update(q);
        ra.addFlashAttribute("msg", "修改成功");
        return "redirect:/admin/questions";
    }

    @PostMapping("/question/delete")
    @ResponseBody
    public Map<String, Object> questionDelete(@RequestParam Integer id, HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        if (!isAdmin(session)) { result.put("success", false); return result; }
        result.put("success", testQuestionService.deleteById(id));
        return result;
    }

    // ==================== 成绩管理 ====================
    @GetMapping("/scores")
    public String scoreList(HttpSession session, Model model) {
        if (!isAdmin(session)) return "redirect:/user/login";
        List<UserTestScore> scores = userTestScoreService.listAll();
        List<Map<String, Object>> scoreList = new ArrayList<>();
        for (UserTestScore s : scores) {
            Map<String, Object> map = new HashMap<>();
            map.put("id", s.getId());
            map.put("userId", s.getUserId());
            map.put("testTime", s.getTestTime());
            map.put("totalScore", s.getTotalScore());
            map.put("remark", s.getRemark());
            User user = userService.getById(s.getUserId());
            map.put("userName", user != null ? user.getUsername() : "未知");
            map.put("userPhone", user != null ? user.getPhone() : "");
            scoreList.add(map);
        }
        model.addAttribute("scores", scoreList);
        return "admin/scores";
    }
}