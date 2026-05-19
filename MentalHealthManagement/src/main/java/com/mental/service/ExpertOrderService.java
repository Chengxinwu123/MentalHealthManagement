package com.mental.service;

import com.mental.entity.ExpertOrder;

import java.util.List;

public interface ExpertOrderService {

    boolean createOrder(ExpertOrder order);

    List<ExpertOrder> listByUserId(Integer userId);

    boolean cancelOrder(Integer orderId, Integer userId);

    List<ExpertOrder> listAll();

    boolean updateStatus(Integer orderId, Integer status);
}