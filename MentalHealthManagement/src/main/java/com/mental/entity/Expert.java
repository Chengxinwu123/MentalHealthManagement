package com.mental.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

@Data
@TableName("mental_expert")
public class Expert implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String expertName;

    private String expertAvatar;

    private String expertTitle;

    private String expertIntro;

    private String expertField;

    private String expertPhone;

    private Integer status;
}