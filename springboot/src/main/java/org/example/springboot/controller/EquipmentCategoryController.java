package org.example.springboot.controller;

import jakarta.annotation.Resource;
import org.example.springboot.common.Result;
import org.example.springboot.entity.EquipmentCategory;
import org.example.springboot.service.EquipmentCategoryService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.*;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import io.swagger.v3.oas.annotations.tags.Tag;
import io.swagger.v3.oas.annotations.Operation;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import java.util.List;

@RestController
@RequestMapping("/equipmentCategory")
@Tag(name = "EquipmentCategory API", description = "提供对EquipmentCategory实体进行基本CRUD操作的接口")
public class EquipmentCategoryController {

    private static final Logger LOGGER = LoggerFactory.getLogger(EquipmentCategoryController.class);

    @Resource
    private EquipmentCategoryService equipmentCategoryService;

    // 根据ID获取EquipmentCategory信息
    @GetMapping("/{id}")
    @Operation(summary = "根据ID获取EquipmentCategory详情")
    public Result<?> getById(@PathVariable int id) {
        LOGGER.info("GET BY ID: " + id);
        return equipmentCategoryService.getById(id);
    }

    // 批量删除EquipmentCategory
    @DeleteMapping("/batch")
    @Operation(summary = "批量删除EquipmentCategory")
    public Result<?> deleteBatch(@RequestParam List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        return equipmentCategoryService.deleteBatch(ids);
    
}
    // 获取所有EquipmentCategory
    @GetMapping
    @Operation(summary = "获取所有EquipmentCategory")
    public Result<?> getAll() {
        LOGGER.info("GET ALL");
        return equipmentCategoryService.getAll();
    }

    // 创建新的EquipmentCategory
    @PostMapping
    @Operation(summary = "创建新的EquipmentCategory")
    public Result<?> create(@RequestBody EquipmentCategory entity) {
        LOGGER.info("POST EquipmentCategory: " + entity);
        return equipmentCategoryService.create(entity);
    }

    // 更新现有的EquipmentCategory
    @PutMapping("/{id}")
    @Operation(summary = "更新现有的EquipmentCategory")
    public Result<?> updatebyId(@PathVariable Long id, @RequestBody EquipmentCategory entity) {
        entity.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT EquipmentCategory ID: " + id + ", entity: " + entity);
        return equipmentCategoryService.updateById(entity.getId(),entity);
    }

    // 删除指定ID的EquipmentCategory
    @DeleteMapping("/{id}")
    @Operation(summary = "删除指定ID的EquipmentCategory")
    public Result<?> deleteById(@PathVariable int id) {
        LOGGER.info("DELETE EquipmentCategory ID: " + id);
        return equipmentCategoryService.deleteById(id);
    }

    // 分页查询EquipmentCategory
    @GetMapping("/page")
    @Operation(summary = "分页查询EquipmentCategory列表")
    public Result<?> getByPage(
                             @RequestParam(defaultValue = "1") Integer currentPage, 
                             @RequestParam(defaultValue = "10") Integer size,
                             @RequestParam(defaultValue = "") String name) {
        return Result.success(equipmentCategoryService.getByPage(name,currentPage,size));
    }
}
