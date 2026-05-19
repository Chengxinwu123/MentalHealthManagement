package com.mental.service;

import com.mental.entity.User;

import java.util.List;

public interface UserService {

    boolean register(User user);

    User login(String phone, String password);

    boolean existsByPhone(String phone);

    User getById(Integer id);

    boolean updateProfile(User user);

    boolean resetPassword(Integer id, String oldPassword, String newPassword);

    boolean updateAvatar(Integer id, String avatar);

    List<User> listAllStudents();

    boolean adminUpdate(User user);

    boolean adminResetPassword(Integer id, String newPassword);

    boolean deleteById(Integer id);
}