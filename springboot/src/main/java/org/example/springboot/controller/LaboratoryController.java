package org.example.springboot.controller;

import jakarta.annotation.Resource;
import org.example.springboot.common.Result;
import org.example.springboot.entity.Laboratory;
import org.example.springboot.service.LaboratoryService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

@RestController
@RequestMapping("/laboratory")
@Tag(name = "Laboratory API", description = "提供对Laboratory实体进行基本CRUD操作的接口")
public class LaboratoryController {

    private static final Logger LOGGER = LoggerFactory.getLogger(LaboratoryController.class);

    @Resource
    private LaboratoryService laboratoryService;

    // 根据ID获取Laboratory信息
    @GetMapping("/{id}")
    @Operation(summary = "根据ID获取Laboratory详情")
    public Result<?> getById(@PathVariable int id) {
        LOGGER.info("GET BY ID: " + id);
        return laboratoryService.getById(id);
    }

    // 批量删除Laboratory
    @DeleteMapping("/batch")
    @Operation(summary = "批量删除Laboratory")
    public Result<?> deleteBatch(@RequestParam List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        return laboratoryService.deleteBatch(ids);
    }

    // 获取所有Laboratory
    @GetMapping
    @Operation(summary = "获取所有Laboratory")
    public Result<?> getAll() {
        LOGGER.info("GET ALL");
        return laboratoryService.getAll();
    }

    // 创建新的Laboratory
    @PostMapping
    @Operation(summary = "创建新的Laboratory")
    public Result<?> create(@RequestBody Laboratory entity) {
        LOGGER.info("POST Laboratory: " + entity);
        return laboratoryService.create(entity);
    }

    @PostMapping("/upload/img")
    @Operation(summary = "上传实验室图片")
    public Result<?> uploadImage(@RequestParam("file") MultipartFile file) {
        return laboratoryService.uploadImage(file);
    }

    // 更新现有的Laboratory
    @PutMapping("/{id}")
    @Operation(summary = "更新现有的Laboratory")
    public Result<?> updatebyId(@PathVariable Long id, @RequestBody Laboratory entity) {
        entity.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT Laboratory ID: " + id + ", entity: " + entity);
        return laboratoryService.updateById(entity.getId(),entity);
    }

    // 删除指定ID的Laboratory
    @DeleteMapping("/{id}")
    @Operation(summary = "删除指定ID的Laboratory")
    public Result<?> deleteById(@PathVariable int id) {
        LOGGER.info("DELETE Laboratory ID: " + id);
        return laboratoryService.deleteById(id);
    }

    // 分页查询Laboratory
    @GetMapping("/page")
    @Operation(summary = "分页查询Laboratory列表")
    public Result<?> getByPage(
                             @RequestParam(defaultValue = "") String name,
                             @RequestParam(defaultValue = "") Integer facultyId,
                             @RequestParam(defaultValue = "1") Integer currentPage, 
                             @RequestParam(defaultValue = "10") Integer size) {
        return Result.success(laboratoryService.getByPage(name,facultyId,currentPage,size));
    }
}
