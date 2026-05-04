package org.example.springboot.controller;

import jakarta.annotation.Resource;
import org.example.springboot.common.Result;
import org.example.springboot.entity.EquipmentFeedback;
import org.example.springboot.service.EquipmentFeedbackService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.*;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import io.swagger.v3.oas.annotations.tags.Tag;
import io.swagger.v3.oas.annotations.Operation;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import java.util.List;

@RestController
@RequestMapping("/equipmentFeedback")
@Tag(name = "EquipmentFeedback API", description = "提供对EquipmentFeedback实体进行基本CRUD操作的接口")
public class EquipmentFeedbackController {

    private static final Logger LOGGER = LoggerFactory.getLogger(EquipmentFeedbackController.class);

    @Resource
    private EquipmentFeedbackService equipmentFeedbackService;

    // 根据ID获取EquipmentFeedback信息
    @GetMapping("/{id}")
    @Operation(summary = "根据ID获取EquipmentFeedback详情")
    public Result<?> getById(@PathVariable int id) {
        LOGGER.info("GET BY ID: " + id);
        return equipmentFeedbackService.getById(id);
    }

    // 批量删除EquipmentFeedback
    @DeleteMapping("/batch")
    @Operation(summary = "批量删除EquipmentFeedback")
    public Result<?> deleteBatch(@RequestParam List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        return equipmentFeedbackService.deleteBatch(ids);
    
}
    // 获取所有EquipmentFeedback
    @GetMapping
    @Operation(summary = "获取所有EquipmentFeedback")
    public Result<?> getAll() {
        LOGGER.info("GET ALL");
        return equipmentFeedbackService.getAll();
    }

    // 创建新的EquipmentFeedback
    @PostMapping
    @Operation(summary = "创建新的EquipmentFeedback")
    public Result<?> create(@RequestBody EquipmentFeedback entity) {
        LOGGER.info("POST EquipmentFeedback: " + entity);
        return equipmentFeedbackService.create(entity);
    }

    // 更新现有的EquipmentFeedback
    @PutMapping("/{id}")
    @Operation(summary = "更新现有的EquipmentFeedback")
    public Result<?> updatebyId(@PathVariable Long id, @RequestBody EquipmentFeedback entity) {
        entity.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT EquipmentFeedback ID: " + id + ", entity: " + entity);
        return equipmentFeedbackService.updateById(entity.getId(),entity);
    }

    // 删除指定ID的EquipmentFeedback
    @DeleteMapping("/{id}")
    @Operation(summary = "删除指定ID的EquipmentFeedback")
    public Result<?> deleteById(@PathVariable int id) {
        LOGGER.info("DELETE EquipmentFeedback ID: " + id);
        return equipmentFeedbackService.deleteById(id);
    }
    // 根据equipmentApplicationId查询equipmentFeedback
    @GetMapping("/isExistRecordByEquipmentApplicationId/{equipmentApplicationId}")
    @Operation(summary = "根据equipmentApplicationId查询equipmentFeedback")
    public Result<?> isExistRecordByEquipmentApplicationId(@PathVariable Long equipmentApplicationId) {
        return equipmentFeedbackService.isExistRecordByEquipmentApplicationId(equipmentApplicationId);
    }

    // 分页查询EquipmentFeedback
    @GetMapping("/page")
    @Operation(summary = "分页查询EquipmentFeedback列表")
    public Result<?> getByPage(
                             @RequestParam(defaultValue = "1") Integer currentPage, 
                             @RequestParam(defaultValue = "10") Integer size,
                             @RequestParam(required = false) String equipmentNameModel,
                             @RequestParam(required = false) String userId,      
                             @RequestParam(required = false) String replyUserId) {
        return Result.success(equipmentFeedbackService.getByPage(currentPage,size,equipmentNameModel,userId,replyUserId));
    }
}
