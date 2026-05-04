package org.example.springboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;

@Data
@Schema(description = "equipment")
@TableName("equipment")
public class Equipment {
    @TableId(value = "id", type = IdType.AUTO)
    @Schema(description = "设备唯一标识符")
    private Long id;
    @Schema(description = "设备名称及型号，合并名称和型号信息，便于统一管理和查询")
    private String nameModel;
    @Schema(description = "设备规格,可为空，描述设备的具体技术参数等信息")
    private String specifications;
    @Schema(description = "生产厂家")
    private String manufacturer;
    @Schema(description = "购置日期")
    private LocalDate purchaseDate;
    @Schema(description = "设备价格")
    private BigDecimal price;
    @Schema(description = "设备分类ID，用于关联设备分类表")
    private Integer categoryId;
    @Schema(description = "设备分类")
    @TableField(exist = false)
    private EquipmentCategory category;
        @Schema(description = "实验室ID，用于关联实验室信息表，标识设备所属的实验室")
    private Integer labId;
    // 设备总数
    @Schema(description = "设备总数")
    private Integer count;
    // 可用设备
    @Schema(description = "可用设备")
    private Integer availableCount;

    // 维修中
    @Schema(description = "维修中")
    private Integer underRepairCount;
    // 停用
    @Schema(description = "停用")
    private Integer outOfServiceCount;
    @Schema(description = "设备详细描述")
    private String description;

    @Schema(description = "实验室")
    @TableField(exist = false)
    private Laboratory lab;

    @Schema(description = "设备创建时间")
    private Timestamp createdAt;
    @Schema(description = "设备更新时间")
    private Timestamp updatedAt;
}
