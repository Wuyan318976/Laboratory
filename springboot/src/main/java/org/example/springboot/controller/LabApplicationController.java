package org.example.springboot.controller;

import jakarta.annotation.Resource;
import org.example.springboot.common.Result;
import org.example.springboot.entity.LabApplication;
import org.example.springboot.service.LabApplicationService;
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
@RequestMapping("/labApplication")
@Tag(name = "LabApplication API", description = "提供对LabApplication实体进行基本CRUD操作的接口")
public class LabApplicationController {

    private static final Logger LOGGER = LoggerFactory.getLogger(LabApplicationController.class);

    @Resource
    private LabApplicationService labApplicationService;

    // 根据ID获取LabApplication信息
    @GetMapping("/{id}")
    @Operation(summary = "根据ID获取LabApplication详情")
    public Result<?> getById(@PathVariable int id) {
        LOGGER.info("GET BY ID: " + id);
        return labApplicationService.getById(id);
    }

    // 批量删除LabApplication
    @DeleteMapping("/batch")
    @Operation(summary = "批量删除LabApplication")
    public Result<?> deleteBatch(@RequestParam List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        return labApplicationService.deleteBatch(ids);
    
}
    // 获取所有LabApplication
    @GetMapping
    @Operation(summary = "获取所有LabApplication")
    public Result<?> getAll() {
        LOGGER.info("GET ALL");
        return labApplicationService.getAll();
    }

    // 创建新的LabApplication
    @PostMapping
    @Operation(summary = "创建新的LabApplication")
    public Result<?> create(@RequestBody LabApplication entity) {
        LOGGER.info("POST LabApplication: " + entity);
        return labApplicationService.create(entity);
    }

    // 更新现有的LabApplication
    @PutMapping("/{id}")
    @Operation(summary = "更新现有的LabApplication")
    public Result<?> updatebyId(@PathVariable Long id, @RequestBody LabApplication entity) {
        entity.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT LabApplication ID: " + id + ", entity: " + entity);
        return labApplicationService.updateById(entity.getId(),entity);
    }

    // 删除指定ID的LabApplication
    @DeleteMapping("/{id}")
    @Operation(summary = "删除指定ID的LabApplication")
    public Result<?> deleteById(@PathVariable int id) {
        LOGGER.info("DELETE LabApplication ID: " + id);
        return labApplicationService.deleteById(id);
    }

    @GetMapping("/available-periods")
    @Operation(summary = "获取实验室可用时间段")
    public Result<?> getAvailablePeriods(@RequestParam int labId, @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate applyDate) {
        return labApplicationService.getAvailablePeriods(labId, applyDate);
    }
    // 分页查询LabApplication
    @GetMapping("/page")
    @Operation(summary = "分页查询LabApplication列表")
    public Result<?> getByPage(
                             @RequestParam(defaultValue = "1") Integer currentPage, 
                             @RequestParam(defaultValue = "10") Integer size,
                             @RequestParam(required = false) String labId,
                             @RequestParam(required = false) String userId  ) {
        return Result.success(labApplicationService.getByPage(labId,userId,currentPage,size));
    }
}
