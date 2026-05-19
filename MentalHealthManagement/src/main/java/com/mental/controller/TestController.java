package com.mental.controller;

import com.mental.entity.TestQuestion;
import com.mental.entity.User;
import com.mental.entity.UserTestScore;
import com.mental.service.TestQuestionService;
import com.mental.service.UserTestScoreService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/test")
public class TestController {

    @Autowired
    private TestQuestionService testQuestionService;

    @Autowired
    private UserTestScoreService userTestScoreService;

    @GetMapping("/start")
    public String start(HttpSession session, Model model) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return "redirect:/user/login";
        }
        List<TestQuestion> questions = testQuestionService.listAll();
        if (questions.isEmpty()) {
            model.addAttribute("errorMsg", "暂无测试题目");
            return "test/empty";
        }
        model.addAttribute("questions", questions);
        return "test/exam";
    }

    @PostMapping("/submit")
    @ResponseBody
    public Map<String, Object> submit(@RequestParam Map<String, String> answers,
                                      HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            result.put("success", false);
            result.put("msg", "请先登录");
            return result;
        }
        List<TestQuestion> questions = testQuestionService.listAll();
        int totalScore = 0;
        int correctCount = 0;
        for (TestQuestion q : questions) {
            String userAnswer = answers.get("q_" + q.getId());
            if (userAnswer != null && userAnswer.equalsIgnoreCase(q.getRightAnswer())) {
                totalScore += q.getQuestionScore();
                correctCount++;
            }
        }
        String remark;
        if (totalScore >= 90) remark = "心理健康状况优秀";
        else if (totalScore >= 70) remark = "心理健康状况良好";
        else if (totalScore >= 60) remark = "心理健康状况一般，建议关注";
        else remark = "心理健康状况较差，建议寻求专业帮助";

        UserTestScore score = new UserTestScore();
        score.setUserId(user.getId());
        score.setTotalScore(totalScore);
        score.setRemark(remark);
        userTestScoreService.saveScore(score);

        result.put("success", true);
        result.put("totalScore", totalScore);
        result.put("correctCount", correctCount);
        result.put("totalCount", questions.size());
        result.put("remark", remark);
        return result;
    }
}