package org.example.springboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;
import org.example.springboot.entity.User;
import org.example.springboot.entity.Laboratory;

import java.sql.Timestamp;
import java.time.LocalDate;

@Data
@Schema(description = "lab_application")
@TableName("lab_application")
public class LabApplication {
    @TableId(value = "id", type = IdType.AUTO)
    @Schema(description = "申请唯一标识符")
    private Long id;
    @Schema(description = "申请人ID，用于关联用户表")
    private Integer userId;
    @Schema(description = "申请人")
    @TableField(exist = false)
    private User user;
    @Schema(description = "申请日期")
    private LocalDate applyDate;
    @Schema(description = "申请时间段，支持08:40-09:40、10:00-11:40、14:00-15:40、16:00-17:40、19:00-20:40")
    private String applyPeriod;
    @Schema(description = "申请实验室ID，用于关联实验室表")
    private Integer labId;
    @Schema(description = "申请实验室")
    @TableField(exist = false)
    private Laboratory lab;
    @Schema(description = "申请状态，枚举类型，包括PENDING（待审批）、APPROVED（已批准）、REJECTED（已拒绝），默认为PENDING")
    private String status;
    @Schema(description = "申请创建时间")
    private Timestamp createdAt;
    @Schema(description = "申请更新时间")
    private Timestamp updatedAt;
}
