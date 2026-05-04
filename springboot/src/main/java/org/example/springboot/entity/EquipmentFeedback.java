package org.example.springboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.sql.Timestamp;
import java.time.LocalDateTime;

@Data
@Schema(description = "equipment_feedback")
@TableName("equipment_feedback")
public class EquipmentFeedback {
    @TableId(value = "id", type = IdType.AUTO)
    @Schema(description = "唯一标识一条反馈记录")
    private Long id;
    @Schema(description = "关联设备，用于确定反馈针对的设备")
    private Integer equipmentId;
    @Schema(description = "关联设备")
    @TableField(exist = false)
    private Equipment equipment;
    @Schema(description = "关联用户，记录反馈者信息")
    private Integer userId;
    @Schema(description = "反馈者")
    @TableField(exist = false)
    private User user;
    @Schema(description = "用户对设备的具体反馈描述")
    private String feedbackContent;
    @Schema(description = "申请记录id")
    private Integer equipmentApplicationId;
    @Schema(description = "记录反馈发生的时间")
    private Timestamp feedbackTime;
    @Schema(description = "反馈的处理进度状态，枚举类型，大写")
    private String status;
    @Schema(description = "方便处理反馈时与用户沟通")
    private String contactInfo;
    @Schema(description = "对用户反馈的回复内容")
    private String replyContent;
    @Schema(description = "记录回复的时间")
    private Timestamp replyTime;
    @Schema(description = "回复人id，关联用户表")
    private Integer replyUserId;
    @Schema(description = "回复人")
    @TableField(exist = false)
    private User replyUser;
}
