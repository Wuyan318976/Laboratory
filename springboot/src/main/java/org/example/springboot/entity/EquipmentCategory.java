package org.example.springboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.sql.Timestamp;

@Data
@Schema(description = "equipment_category")
@TableName("equipment_category")
public class EquipmentCategory {
    @TableId(value = "id", type = IdType.AUTO)
    @Schema(description = "分类唯一标识符")
    private Long id;
    @Schema(description = "分类名称")
    private String name;
    @Schema(description = "分类详细描述，可包含分类的特点、适用范围等信息")
    private String description;
    @Schema(description = "分类创建时间")
    private Timestamp createdAt;
    @Schema(description = "分类更新时间")
    private Timestamp updatedAt;
}
