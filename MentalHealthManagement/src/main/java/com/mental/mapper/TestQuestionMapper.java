package com.mental.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.mental.entity.TestQuestion;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface TestQuestionMapper extends BaseMapper<TestQuestion> {
}