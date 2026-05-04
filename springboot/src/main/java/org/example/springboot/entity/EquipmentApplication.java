package org.example.springboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.sql.Timestamp;
import java.time.LocalDate;

@Data
@Schema(description = "equipment_application")
@TableName("equipment_application")
public class EquipmentApplication {
    @TableId(value = "id", type = IdType.AUTO)
    @Schema(description = "申请唯一标识符")
    private Long id;
    @Schema(description = "申请人ID，用于关联用户表")
    private Integer userId;
    @Schema(description = "申请人")
    @TableField(exist = false)
    private User user;
    @Schema(description = "申请实验器材")
    @TableField(exist = false)
    private Equipment equipment;
    @Schema(description = "申请日期")
    private LocalDate applyDate;
    @Schema(description = "申请时间段，支持08:40-09:40、10:00-11:40、14:00-15:40、16:00-17:40、19:00-20:40")
    private String applyPeriod;
    @Schema(description = "申请实验器材id")
    private Integer equipmentId;
    @Schema(description = "申请数量，默认为1")
    private Integer quantity;
    @Schema(description = "申请理由")
    private String reason;
    @Schema(description = "申请状态，枚举类型，包括PENDING（待审批）、APPROVED（已批准）、REJECTED（已拒绝），默认为PENDING")
    private String status;
    @Schema(description = "申请创建时间")
    private Timestamp createdAt;
    @Schema(description = "申请更新时间")
    private Timestamp updatedAt;
}
