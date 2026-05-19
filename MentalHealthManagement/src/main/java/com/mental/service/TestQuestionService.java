package com.mental.service;

import com.mental.entity.TestQuestion;

import java.util.List;

public interface TestQuestionService {

    List<TestQuestion> listAll();

    TestQuestion getById(Integer id);

    boolean save(TestQuestion question);

    boolean update(TestQuestion question);

    boolean deleteById(Integer id);
}