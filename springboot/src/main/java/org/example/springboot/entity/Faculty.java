package org.example.springboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Data
@Schema(description = "faculty")
@TableName("faculty")
public class Faculty {
    @TableId(value = "id", type = IdType.AUTO)
    @Schema(description = "学院唯一标识符")
    private Long id;
    @Schema(description = "学院名称")
    private String name;
    @Schema(description = "院长姓名")
    private String dean;
    @Schema(description = "学院联系方式，如电话号码或邮箱")
    private String contactInfo;
    @Schema(description = "学院详细描述，可包含学院的历史、专业设置等信息")
    private String description;
}
