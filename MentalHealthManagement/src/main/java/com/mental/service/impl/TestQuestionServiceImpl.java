package com.mental.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.mental.entity.TestQuestion;
import com.mental.mapper.TestQuestionMapper;
import com.mental.service.TestQuestionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class TestQuestionServiceImpl implements TestQuestionService {

    @Autowired
    private TestQuestionMapper testQuestionMapper;

    @Override
    public List<TestQuestion> listAll() {
        QueryWrapper<TestQuestion> wrapper = new QueryWrapper<>();
        wrapper.orderByAsc("question_no");
        return testQuestionMapper.selectList(wrapper);
    }

    @Override
    public TestQuestion getById(Integer id) {
        return testQuestionMapper.selectById(id);
    }

    @Override
    public boolean save(TestQuestion question) {
        return testQuestionMapper.insert(question) > 0;
    }

    @Override
    public boolean update(TestQuestion question) {
        return testQuestionMapper.updateById(question) > 0;
    }

    @Override
    public boolean deleteById(Integer id) {
        return testQuestionMapper.deleteById(id) > 0;
    }
}