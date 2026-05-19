package com.mental.service;

import com.mental.entity.Expert;

import java.util.List;

public interface ExpertService {

    List<Expert> listAvailable();

    Expert getById(Integer id);

    List<Expert> listAll();

    boolean save(Expert expert);

    boolean update(Expert expert);

    boolean deleteById(Integer id);
}