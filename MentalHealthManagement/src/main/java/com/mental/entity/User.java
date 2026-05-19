package com.mental.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

@Data
@TableName("user")
public class User implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String phone;

    private String username;

    private String school;

    private String nickname;

    private String email;

    private String password;

    private String avatar;

    private Integer isAdmin;

    private Date createTime;

    private Date updateTime;
}