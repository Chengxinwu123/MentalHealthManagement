package com.mental.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.mental.entity.Expert;
import com.mental.mapper.ExpertMapper;
import com.mental.service.ExpertService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ExpertServiceImpl implements ExpertService {

    @Autowired
    private ExpertMapper expertMapper;

    @Override
    public List<Expert> listAvailable() {
        QueryWrapper<Expert> wrapper = new QueryWrapper<>();
        wrapper.eq("status", 1);
        return expertMapper.selectList(wrapper);
    }

    @Override
    public Expert getById(Integer id) {
        return expertMapper.selectById(id);
    }

    @Override
    public List<Expert> listAll() {
        return expertMapper.selectList(null);
    }

    @Override
    public boolean save(Expert expert) {
        if (expert.getStatus() == null) {
            expert.setStatus(1);
        }
        return expertMapper.insert(expert) > 0;
    }

    @Override
    public boolean update(Expert expert) {
        return expertMapper.updateById(expert) > 0;
    }

    @Override
    public boolean deleteById(Integer id) {
        return expertMapper.deleteById(id) > 0;
    }
}