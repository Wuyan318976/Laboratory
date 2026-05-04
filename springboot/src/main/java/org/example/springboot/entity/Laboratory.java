package org.example.springboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.math.BigDecimal;

@Data
@Schema(description = "laboratory")
@TableName("laboratory")
public class Laboratory {
    @TableId(value = "id", type = IdType.AUTO)
    @Schema(description = "实验室唯一标识符")
    private Long id;
    @Schema(description = "实验室名称")
    private String name;
    @Schema(description = "所属学院ID，用于关联学院表")
    private Integer facultyId;
    @Schema(description = "所属学院")
    @TableField(exist = false)
    private Faculty faculty;
    @Schema(description = "实验室位置，如楼号和房间号")
    private String location;
    @Schema(description = "实验室规章制度")
    private String  regulation;
    @Schema(description = "实验室面积，单位为平方米")
    private BigDecimal area;
    @Schema(description = "实验室负责人姓名")
    private Long adminId;
    @Schema(description = "设枚举类型，包括AVAILABLE（正常使用）、OUT_OF_SERVICE（停用），默认为AVAILABLE")
    private String status;
    @Schema(description = "实验室负责人")
    @TableField(exist = false)
    private User admin;
    @Schema(description = "实验室联系方式，如电话号码或邮箱")
    private String contactInfo;
    @Schema(description = "实验室详细描述，可包含实验室的功能、主要设备等信息")
    private String description;
    @Schema(description = "实验室图片地址")
    private String imageUrl;
    @Schema(description = "实验室人数")
    private Integer peopleCount;
}
