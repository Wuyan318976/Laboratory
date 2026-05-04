package org.example.springboot.controller;

import jakarta.annotation.Resource;
import org.example.springboot.common.Result;
import org.example.springboot.entity.MaintenanceRecord;
import org.example.springboot.service.MaintenanceRecordService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.*;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import io.swagger.v3.oas.annotations.tags.Tag;
import io.swagger.v3.oas.annotations.Operation;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import java.util.List;

@RestController
@RequestMapping("/maintenanceRecord")
@Tag(name = "MaintenanceRecord API", description = "提供对MaintenanceRecord实体进行基本CRUD操作的接口")
public class MaintenanceRecordController {

    private static final Logger LOGGER = LoggerFactory.getLogger(MaintenanceRecordController.class);

    @Resource
    private MaintenanceRecordService maintenanceRecordService;

    // 根据ID获取MaintenanceRecord信息
    @GetMapping("/{id}")
    @Operation(summary = "根据ID获取MaintenanceRecord详情")
    public Result<?> getById(@PathVariable int id) {
        LOGGER.info("GET BY ID: " + id);
        return maintenanceRecordService.getById(id);
    }

    // 批量删除MaintenanceRecord
    @DeleteMapping("/batch")
    @Operation(summary = "批量删除MaintenanceRecord")
    public Result<?> deleteBatch(@RequestParam List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        return maintenanceRecordService.deleteBatch(ids);
    
}
    // 获取所有MaintenanceRecord
    @GetMapping
    @Operation(summary = "获取所有MaintenanceRecord")
    public Result<?> getAll() {
        LOGGER.info("GET ALL");
        return maintenanceRecordService.getAll();
    }

    // 创建新的MaintenanceRecord
    @PostMapping
    @Operation(summary = "创建新的MaintenanceRecord")
    public Result<?> create(@RequestBody MaintenanceRecord entity) {
        LOGGER.info("POST MaintenanceRecord: " + entity);
        return maintenanceRecordService.create(entity);
    }
    // 根据equipmentId查询maintenanceRecord
    @GetMapping("/isExistPendingRecord/{equipmentId}")
    @Operation(summary = "根据equipmentId查询maintenanceRecord")
    public Result<?> isExistPendingRecord(@PathVariable Long equipmentId) {
        return maintenanceRecordService.isExistPendingRecord(equipmentId);
    }
    // 更新现有的MaintenanceRecord
    @PutMapping("/{id}")
    @Operation(summary = "更新现有的MaintenanceRecord")
    public Result<?> updatebyId(@PathVariable Long id, @RequestBody MaintenanceRecord entity) {
        entity.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT MaintenanceRecord ID: " + id + ", entity: " + entity);
        return maintenanceRecordService.updateById(entity.getId(),entity);
    }

    // 删除指定ID的MaintenanceRecord
    @DeleteMapping("/{id}")
    @Operation(summary = "删除指定ID的MaintenanceRecord")
    public Result<?> deleteById(@PathVariable int id) {
        LOGGER.info("DELETE MaintenanceRecord ID: " + id);
        return maintenanceRecordService.deleteById(id);
    }

    // 分页查询MaintenanceRecord
    @GetMapping("/page")
    @Operation(summary = "分页查询MaintenanceRecord列表")
    public Result<?> getByPage( 
                             @RequestParam(defaultValue = "1") Integer currentPage, 
                             @RequestParam(defaultValue = "10") Integer size,
                             @RequestParam(required = false) String equipmentNameModel,
                             @RequestParam(required = false) String maintenanceStatus,
                             @RequestParam(required = false) String userId) {
        return Result.success(maintenanceRecordService.getByPage(currentPage,size,equipmentNameModel,maintenanceStatus,userId));
    }
}
