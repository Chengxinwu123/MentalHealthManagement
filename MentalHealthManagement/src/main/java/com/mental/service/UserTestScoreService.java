package com.mental.service;

import com.mental.entity.UserTestScore;

import java.util.List;

public interface UserTestScoreService {

    boolean saveScore(UserTestScore score);

    List<UserTestScore> listByUserId(Integer userId);

    List<UserTestScore> listAll();
}