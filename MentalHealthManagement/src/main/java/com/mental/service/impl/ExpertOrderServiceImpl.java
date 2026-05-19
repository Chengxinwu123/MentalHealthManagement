package com.mental.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.mental.entity.ExpertOrder;
import com.mental.mapper.ExpertOrderMapper;
import com.mental.service.ExpertOrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
@Transactional
public class ExpertOrderServiceImpl implements ExpertOrderService {

    @Autowired
    private ExpertOrderMapper expertOrderMapper;

    @Override
    public boolean createOrder(ExpertOrder order) {
        if (order.getCreateTime() == null) {
            order.setCreateTime(new Date());
        }
        if (order.getOrderStatus() == null) {
            order.setOrderStatus(0);
        }
        return expertOrderMapper.insert(order) > 0;
    }

    @Override
    public List<ExpertOrder> listByUserId(Integer userId) {
        return expertOrderMapper.selectByUserId(userId);
    }

    @Override
    public boolean cancelOrder(Integer orderId, Integer userId) {
        ExpertOrder order = expertOrderMapper.selectById(orderId);
        if (order != null && order.getUserId().equals(userId) && order.getOrderStatus() == 0) {
            order.setOrderStatus(3);
            return expertOrderMapper.updateById(order) > 0;
        }
        return false;
    }

    @Override
    public List<ExpertOrder> listAll() {
        return expertOrderMapper.selectAll();
    }

    @Override
    public boolean updateStatus(Integer orderId, Integer status) {
        ExpertOrder order = expertOrderMapper.selectById(orderId);
        if (order == null) return false;
        order.setOrderStatus(status);
        return expertOrderMapper.updateById(order) > 0;
    }
}