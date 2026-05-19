package com.mental.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.mental.entity.Expert;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface ExpertMapper extends BaseMapper<Expert> {
}