package com.mental.controller;

import com.mental.entity.ExpertOrder;
import com.mental.entity.User;
import com.mental.entity.UserTestScore;
import com.mental.service.ExpertOrderService;
import com.mental.service.UserTestScoreService;
import com.mental.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.UUID;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    @Autowired
    private ExpertOrderService expertOrderService;

    @Autowired
    private UserTestScoreService userTestScoreService;

    @GetMapping("/login")
    public String toLogin() {
        return "user/login";
    }

    @GetMapping("/register")
    public String toRegister() {
        return "user/register";
    }

    @PostMapping("/login")
    public String login(@RequestParam String phone,
                        @RequestParam String password,
                        HttpSession session,
                        Model model) {
        User user = userService.login(phone, password);
        if (user != null) {
            session.setAttribute("currentUser", user);
            if (user.getIsAdmin() == 1) {
                return "redirect:/admin/index";
            }
            return "redirect:/index";
        }
        model.addAttribute("errorMsg", "手机号或密码错误");
        return "user/login";
    }

    @PostMapping("/register")
    public String register(@RequestParam String phone,
                           @RequestParam String username,
                           @RequestParam String password,
                           @RequestParam String confirmPassword,
                           @RequestParam(required = false) String school,
                           @RequestParam(required = false) String nickname,
                           @RequestParam(required = false) String email,
                           Model model) {
        if (!password.equals(confirmPassword)) {
            model.addAttribute("errorMsg", "两次输入的密码不一致");
            return "user/register";
        }
        if (userService.existsByPhone(phone)) {
            model.addAttribute("errorMsg", "该手机号已注册");
            return "user/register";
        }
        User user = new User();
        user.setPhone(phone);
        user.setUsername(username);
        user.setPassword(password);
        user.setSchool(school);
        user.setNickname(nickname);
        user.setEmail(email);
        boolean success = userService.register(user);
        if (success) {
            model.addAttribute("successMsg", "注册成功，请登录");
            return "user/login";
        }
        model.addAttribute("errorMsg", "注册失败，请稍后重试");
        return "user/register";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/user/login";
    }

    @GetMapping("/profile")
    public String profile(HttpSession session, Model model) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) return "redirect:/user/login";
        User freshUser = userService.getById(user.getId());
        model.addAttribute("user", freshUser);
        return "user/profile";
    }

    @PostMapping("/updateProfile")
    public String updateProfile(@RequestParam String username,
                                @RequestParam String phone,
                                @RequestParam(required = false) String nickname,
                                @RequestParam(required = false) String school,
                                @RequestParam(required = false) String email,
                                HttpSession session,
                                RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) return "redirect:/user/login";
        User updateUser = new User();
        updateUser.setId(user.getId());
        updateUser.setUsername(username);
        updateUser.setPhone(phone);
        updateUser.setNickname(nickname);
        updateUser.setSchool(school);
        updateUser.setEmail(email);
        boolean success = userService.updateProfile(updateUser);
        if (success) {
            User freshUser = userService.getById(user.getId());
            session.setAttribute("currentUser", freshUser);
            redirectAttributes.addFlashAttribute("successMsg", "个人信息修改成功");
        } else {
            redirectAttributes.addFlashAttribute("errorMsg", "修改失败");
        }
        return "redirect:/user/profile";
    }

    @GetMapping("/resetPwd")
    public String resetPwdPage() {
        return "user/resetPwd";
    }

    @PostMapping("/resetPwd")
    public String resetPwd(@RequestParam String oldPassword,
                           @RequestParam String newPassword,
                           @RequestParam String confirmPassword,
                           HttpSession session,
                           RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) return "redirect:/user/login";
        if (!newPassword.equals(confirmPassword)) {
            redirectAttributes.addFlashAttribute("errorMsg", "两次输入的新密码不一致");
            return "redirect:/user/resetPwd";
        }
        boolean success = userService.resetPassword(user.getId(), oldPassword, newPassword);
        if (success) {
            redirectAttributes.addFlashAttribute("successMsg", "密码修改成功，请重新登录");
            session.invalidate();
            return "redirect:/user/login";
        }
        redirectAttributes.addFlashAttribute("errorMsg", "原密码错误");
        return "redirect:/user/resetPwd";
    }

    @PostMapping("/uploadAvatar")
    @ResponseBody
    public java.util.Map<String, Object> uploadAvatar(@RequestParam("file") MultipartFile file,
                                                      HttpSession session) {
        java.util.Map<String, Object> result = new java.util.HashMap<>();
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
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
        String suffix = originalFilename.substring(originalFilename.lastIndexOf("."));
        String fileName = UUID.randomUUID().toString() + suffix;
        String savePath = session.getServletContext().getRealPath("/uploads/avatar/");
        File dir = new File(savePath);
        if (!dir.exists()) dir.mkdirs();
        try {
            file.transferTo(new File(savePath + fileName));
            String avatarPath = "/uploads/avatar/" + fileName;
            userService.updateAvatar(user.getId(), avatarPath);
            User freshUser = userService.getById(user.getId());
            session.setAttribute("currentUser", freshUser);
            result.put("success", true);
            result.put("avatarPath", avatarPath);
        } catch (IOException e) {
            result.put("success", false);
            result.put("msg", "上传失败");
        }
        return result;
    }

    @GetMapping("/myOrders")
    public String myOrders(HttpSession session, Model model) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) return "redirect:/user/login";
        List<ExpertOrder> orders = expertOrderService.listByUserId(user.getId());
        model.addAttribute("orders", orders);
        return "user/myOrders";
    }

    @PostMapping("/cancelOrder")
    @ResponseBody
    public java.util.Map<String, Object> cancelOrder(@RequestParam Integer orderId,
                                                     HttpSession session) {
        java.util.Map<String, Object> result = new java.util.HashMap<>();
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            result.put("success", false);
            return result;
        }
        boolean success = expertOrderService.cancelOrder(orderId, user.getId());
        result.put("success", success);
        return result;
    }

    @GetMapping("/myScores")
    public String myScores(HttpSession session, Model model) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) return "redirect:/user/login";
        List<UserTestScore> scores = userTestScoreService.listByUserId(user.getId());
        model.addAttribute("scores", scores);
        return "user/myScores";
    }
}