package com.mental.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.mental.entity.User;
import com.mental.mapper.UserMapper;
import com.mental.service.UserService;
import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    @Override
    public boolean register(User user) {
        if (existsByPhone(user.getPhone())) {
            return false;
        }
        String hashedPassword = BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());
        user.setPassword(hashedPassword);
        user.setIsAdmin(0);
        return userMapper.insert(user) > 0;
    }

    @Override
    public User login(String phone, String password) {
        User user = userMapper.selectByPhone(phone);
        if (user == null) return null;
        try {
            if (BCrypt.checkpw(password, user.getPassword())) {
                return user;
            }
        } catch (IllegalArgumentException e) {
            // 数据库中密码格式不正确，尝试重新加密更新
            String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
            user.setPassword(hashedPassword);
            userMapper.updateById(user);
            return user;
        }
        return null;
    }

    @Override
    public boolean existsByPhone(String phone) {
        return userMapper.selectByPhone(phone) != null;
    }

    @Override
    public User getById(Integer id) {
        return userMapper.selectById(id);
    }

    @Override
    public boolean updateProfile(User user) {
        User existing = userMapper.selectById(user.getId());
        if (existing == null) return false;
        existing.setUsername(user.getUsername());
        existing.setNickname(user.getNickname());
        existing.setSchool(user.getSchool());
        existing.setEmail(user.getEmail());
        existing.setPhone(user.getPhone());
        return userMapper.updateById(existing) > 0;
    }

    @Override
    public boolean resetPassword(Integer id, String oldPassword, String newPassword) {
        User user = userMapper.selectById(id);
        if (user == null) return false;
        if (!BCrypt.checkpw(oldPassword, user.getPassword())) return false;
        String hashedPassword = BCrypt.hashpw(newPassword, BCrypt.gensalt());
        user.setPassword(hashedPassword);
        return userMapper.updateById(user) > 0;
    }

    @Override
    public boolean updateAvatar(Integer id, String avatar) {
        User user = userMapper.selectById(id);
        if (user == null) return false;
        user.setAvatar(avatar);
        return userMapper.updateById(user) > 0;
    }

    @Override
    public List<User> listAllStudents() {
        QueryWrapper<User> wrapper = new QueryWrapper<>();
        wrapper.eq("is_admin", 0).orderByDesc("create_time");
        return userMapper.selectList(wrapper);
    }

    @Override
    public boolean adminUpdate(User user) {
        User existing = userMapper.selectById(user.getId());
        if (existing == null) return false;
        existing.setUsername(user.getUsername());
        existing.setPhone(user.getPhone());
        existing.setNickname(user.getNickname());
        existing.setSchool(user.getSchool());
        existing.setEmail(user.getEmail());
        return userMapper.updateById(existing) > 0;
    }

    @Override
    public boolean adminResetPassword(Integer id, String newPassword) {
        User user = userMapper.selectById(id);
        if (user == null) return false;
        String hashedPassword = BCrypt.hashpw(newPassword, BCrypt.gensalt());
        user.setPassword(hashedPassword);
        return userMapper.updateById(user) > 0;
    }

    @Override
    public boolean deleteById(Integer id) {
        return userMapper.deleteById(id) > 0;
    }
}