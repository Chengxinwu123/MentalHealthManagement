package com.mental.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.mental.entity.UserTestScore;
import com.mental.mapper.UserTestScoreMapper;
import com.mental.service.UserTestScoreService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class UserTestScoreServiceImpl implements UserTestScoreService {

    @Autowired
    private UserTestScoreMapper userTestScoreMapper;

    @Override
    public boolean saveScore(UserTestScore score) {
        return userTestScoreMapper.insert(score) > 0;
    }

    @Override
    public List<UserTestScore> listByUserId(Integer userId) {
        QueryWrapper<UserTestScore> wrapper = new QueryWrapper<>();
        wrapper.eq("user_id", userId).orderByDesc("test_time");
        return userTestScoreMapper.selectList(wrapper);
    }

    @Override
    public List<UserTestScore> listAll() {
        QueryWrapper<UserTestScore> wrapper = new QueryWrapper<>();
        wrapper.orderByDesc("test_time");
        return userTestScoreMapper.selectList(wrapper);
    }
}