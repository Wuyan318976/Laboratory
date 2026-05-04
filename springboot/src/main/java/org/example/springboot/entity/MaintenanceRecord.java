package org.example.springboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDateTime;

@Data
@Schema(description = "maintenance_record")
@TableName("maintenance_record")
public class MaintenanceRecord {
    @TableId(value = "id", type = IdType.AUTO)
    @Schema(description = "主键，自增")
    private Long id;
    @Schema(description = "关联设备表的外键，标识所属设备")
    private Integer equipmentId;
    @Schema(description = "关联设备表的外键，标识所属设备")
    @TableField(exist = false)
    private Equipment equipment;
    @Schema(description = "上报人id（关联用户表）")
    private Integer userId;
    @Schema(description = "上报人姓名")
    @TableField(exist = false)
    private User user;
    @Schema(description = "故障描述")
    private String faultDescription;
    @Schema(description = "维修状态")
    private String maintenanceStatus;
    @Schema(description = "维修费用")
    private BigDecimal maintenanceCost;
    @Schema(description = "维修备注")
    private String maintenanceRemarks;
    @Schema(description = "维修成功数量")
    private Integer successCount;
    @Schema(description = "维修人员")
    private String maintenancePerson;
    @Schema(description = "维修人员联系方式")
    private String maintenanceContact;
    @Schema(description = "申请维修的设备数量（默认为1）")
    private Integer quantity;
    @Schema(description = "记录创建时间")
    private Timestamp createdAt;
    @Schema(description = "记录更新时间")
    private Timestamp updatedAt;
}
