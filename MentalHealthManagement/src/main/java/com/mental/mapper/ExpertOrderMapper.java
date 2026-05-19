package com.mental.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.mental.entity.ExpertOrder;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface ExpertOrderMapper extends BaseMapper<ExpertOrder> {

    List<ExpertOrder> selectByUserId(@Param("userId") Integer userId);

    List<ExpertOrder> selectAll();
}