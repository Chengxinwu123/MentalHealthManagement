package com.mental.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

@Data
@TableName("expert_order")
public class ExpertOrder implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer userId;

    private Integer expertId;

    private Date orderTime;

    private String orderReason;

    private Integer orderStatus;

    private Date createTime;

    @TableField(exist = false)
    private String expertName;

    @TableField(exist = false)
    private String expertTitle;
}