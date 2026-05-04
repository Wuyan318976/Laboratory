package org.example.springboot.controller;

import jakarta.annotation.Resource;
import org.example.springboot.common.Result;
import org.example.springboot.entity.EquipmentApplication;
import org.example.springboot.service.EquipmentApplicationService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.*;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import io.swagger.v3.oas.annotations.tags.Tag;
import io.swagger.v3.oas.annotations.Operation;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/equipmentApplication")
@Tag(name = "EquipmentApplication API", description = "提供对EquipmentApplication实体进行基本CRUD操作的接口")
public class EquipmentApplicationController {

    private static final Logger LOGGER = LoggerFactory.getLogger(EquipmentApplicationController.class);

    @Resource
    private EquipmentApplicationService equipmentApplicationService;

    // 根据ID获取EquipmentApplication信息
    @GetMapping("/{id}")
    @Operation(summary = "根据ID获取EquipmentApplication详情")
    public Result<?> getById(@PathVariable int id) {
        LOGGER.info("GET BY ID: " + id);
        return equipmentApplicationService.getById(id);
    }

    // 批量删除EquipmentApplication
    @DeleteMapping("/batch")
    @Operation(summary = "批量删除EquipmentApplication")
    public Result<?> deleteBatch(@RequestParam List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        return equipmentApplicationService.deleteBatch(ids);
        }
    // 获取所有EquipmentApplication
    @GetMapping
    @Operation(summary = "获取所有EquipmentApplication")
    public Result<?> getAll() {
        LOGGER.info("GET ALL");
        return equipmentApplicationService.getAll();
    }

    // 创建新的EquipmentApplication
    @PostMapping
    @Operation(summary = "创建新的EquipmentApplication")
    public Result<?> create(@RequestBody EquipmentApplication entity) {
        LOGGER.info("POST EquipmentApplication: " + entity);
        return equipmentApplicationService.create(entity);
    }

    // 更新现有的EquipmentApplication
    @PutMapping("/{id}")
    @Operation(summary = "更新现有的EquipmentApplication")
    public Result<?> updatebyId(@PathVariable Long id, @RequestBody EquipmentApplication entity) {
        entity.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT EquipmentApplication ID: " + id + ", entity: " + entity);
        return equipmentApplicationService.updateById(entity.getId(),entity);
    }
    // 获取实验器材可用时间段
    @GetMapping("/available-periods")
    @Operation(summary = "获取实验器材可用时间段")
    public Result<?> getAvailablePeriods(@RequestParam int equipmentId, @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate applyDate) {
        return equipmentApplicationService.getAvailableEquipment(equipmentId, applyDate);
    }

    // 删除指定ID的EquipmentApplication
    @DeleteMapping("/{id}")
    @Operation(summary = "删除指定ID的EquipmentApplication")
    public Result<?> deleteById(@PathVariable int id) {
        LOGGER.info("DELETE EquipmentApplication ID: " + id);
        return equipmentApplicationService.deleteById(id);
    }

    // 分页查询EquipmentApplication
    @GetMapping("/page")
    @Operation(summary = "分页查询EquipmentApplication列表")
    public Result<?> getByPage(
                             @RequestParam(defaultValue = "1") Integer currentPage, 
                             @RequestParam(defaultValue = "10") Integer size,
                             @RequestParam(required = false) String equipmentNameModel,
                             @RequestParam(required = false) String status,
                             @RequestParam(required = false) String userId  ) {
        return Result.success(equipmentApplicationService.getByPage(currentPage,size,equipmentNameModel,status,userId));
    }
}
