package com.mental.controller;

import com.mental.entity.Expert;
import com.mental.entity.ExpertOrder;
import com.mental.entity.User;
import com.mental.service.ExpertOrderService;
import com.mental.service.ExpertService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.text.SimpleDateFormat;
import java.util.*;

@Controller
@RequestMapping("/expert")
public class ExpertController {

    @Autowired
    private ExpertService expertService;

    @Autowired
    private ExpertOrderService expertOrderService;

    @GetMapping("/list")
    public String list(Model model) {
        List<Expert> experts = expertService.listAvailable();
        model.addAttribute("experts", experts);
        return "expert/list";
    }

    @GetMapping("/detail/{id}")
    public String detail(@PathVariable Integer id, Model model) {
        Expert expert = expertService.getById(id);
        if (expert == null) {
            return "redirect:/expert/list";
        }
        model.addAttribute("expert", expert);
        return "expert/detail";
    }

    @GetMapping("/book/{id}")
    public String bookPage(@PathVariable Integer id, Model model, HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            return "redirect:/user/login";
        }
        Expert expert = expertService.getById(id);
        if (expert == null || expert.getStatus() != 1) {
            return "redirect:/expert/list";
        }
        model.addAttribute("expert", expert);
        return "expert/book";
    }

    @PostMapping("/book")
    @ResponseBody
    public Map<String, Object> book(@RequestParam Integer expertId,
                                    @RequestParam String orderTime,
                                    @RequestParam(required = false) String orderReason,
                                    HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            result.put("success", false);
            result.put("msg", "请先登录");
            return result;
        }
        try {
            // 处理datetime-local格式: 2024-01-15T10:30 -> 2024-01-15 10:30
            String timeStr = orderTime.replace("T", " ");
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
            sdf.setLenient(false);
            Date time = sdf.parse(timeStr);

            // 检查时间是否在未来
            if (time.before(new Date())) {
                result.put("success", false);
                result.put("msg", "预约时间必须在当前时间之后");
                return result;
            }

            ExpertOrder order = new ExpertOrder();
            order.setUserId(user.getId());
            order.setExpertId(expertId);
            order.setOrderTime(time);
            order.setOrderReason(orderReason);
            order.setOrderStatus(0);
            order.setCreateTime(new Date());

            boolean success = expertOrderService.createOrder(order);
            if (success) {
                result.put("success", true);
                result.put("msg", "预约成功，请等待专家确认！");
            } else {
                result.put("success", false);
                result.put("msg", "预约失败，请稍后重试");
            }
        } catch (Exception e) {
            result.put("success", false);
            result.put("msg", "时间格式错误：" + e.getMessage());
        }
        return result;
    }
}