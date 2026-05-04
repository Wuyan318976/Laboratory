package org.example.springboot.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import org.example.springboot.common.Result;
import org.example.springboot.entity.Equipment;
import org.example.springboot.service.EquipmentService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/equipment")
@Tag(name = "Equipment API", description = "提供对Equipment实体进行基本CRUD操作的接口")
public class EquipmentController {

    private static final Logger LOGGER = LoggerFactory.getLogger(EquipmentController.class);

    @Resource
    private EquipmentService equipmentService;

    // 根据ID获取Equipment信息
    @GetMapping("/{id}")
    @Operation(summary = "根据ID获取Equipment详情")
    public Result<?> getById(@PathVariable int id) {
        LOGGER.info("GET BY ID: " + id);
        return equipmentService.getById(id);
    }

    // 批量删除Equipment
    @DeleteMapping("/batch")
    @Operation(summary = "批量删除Equipment")
    public Result<?> deleteBatch(@RequestParam List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        return equipmentService.deleteBatch(ids);

    }

    // 获取所有Equipment
    @GetMapping
    @Operation(summary = "获取所有Equipment")
    public Result<?> getAll() {
        LOGGER.info("GET ALL");
        return equipmentService.getAll();
    }

    // 创建新的Equipment
    @PostMapping
    @Operation(summary = "创建新的Equipment")
    public Result<?> create(@RequestBody Equipment entity) {
        LOGGER.info("POST Equipment: " + entity);
        return equipmentService.create(entity);
    }

    // 更新现有的Equipment
    @PutMapping("/{id}")
    @Operation(summary = "更新现有的Equipment")
    public Result<?> updatebyId(@PathVariable Long id, @RequestBody Equipment entity) {
        entity.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT Equipment ID: " + id + ", entity: " + entity);
        return equipmentService.updateById(entity.getId(), entity);
    }

    // 删除指定ID的Equipment
    @DeleteMapping("/{id}")
    @Operation(summary = "删除指定ID的Equipment")
    public Result<?> deleteById(@PathVariable int id) {
        LOGGER.info("DELETE Equipment ID: " + id);
        return equipmentService.deleteById(id);
    }
    // 根据labId获取Equipment
    @GetMapping("/lab/{labId}")
    @Operation(summary = "根据labId获取Equipment")
    public Result<?> getByLabId(@PathVariable int labId) {
        LOGGER.info("GET BY LAB ID: " + labId);
        return equipmentService.getByLabId(labId);
    }
    // 根据labId获取状态为AVAILABLE的Equipment
//    @GetMapping("/lab/{labId}")
//    @Operation(summary = "根据labId获取状态为AVAILABLE的Equipment")
//    public Result<?> getAvailableByLabId(@PathVariable int labId) {
//        LOGGER.info("GET AVAILABLE BY LAB ID: " + labId);
//        return equipmentService.getAvailableByLabId(labId);
//    }

    // 分页查询Equipment
    @GetMapping("/page")
    @Operation(summary = "分页查询Equipment列表")
    public Result<?> getByPage(
            @RequestParam(defaultValue = "") String nameModel,
            @RequestParam(defaultValue = "") String labId,
            @RequestParam(defaultValue = "") String categoryId,

            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "10") Integer size) {
        return Result.success(equipmentService.getByPage(nameModel, labId, categoryId, currentPage, size));
    }
}
