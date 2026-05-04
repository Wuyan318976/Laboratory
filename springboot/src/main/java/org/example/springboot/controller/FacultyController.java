package org.example.springboot.controller;

import jakarta.annotation.Resource;
import org.example.springboot.common.Result;
import org.example.springboot.entity.Faculty;
import org.example.springboot.service.FacultyService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.*;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import io.swagger.v3.oas.annotations.tags.Tag;
import io.swagger.v3.oas.annotations.Operation;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import java.util.List;

@RestController
@RequestMapping("/faculty")
@Tag(name = "Faculty API", description = "提供对Faculty实体进行基本CRUD操作的接口")
public class FacultyController {

    private static final Logger LOGGER = LoggerFactory.getLogger(FacultyController.class);

    @Resource
    private FacultyService facultyService;

    // 根据ID获取Faculty信息
    @GetMapping("/{id}")
    @Operation(summary = "根据ID获取Faculty详情")
    public Result<?> getById(@PathVariable int id) {
        LOGGER.info("GET BY ID: " + id);
        return facultyService.getById(id);
    }

    // 批量删除Faculty
    @DeleteMapping("/batch")
    @Operation(summary = "批量删除Faculty")
    public Result<?> deleteBatch(@RequestParam List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        return facultyService.deleteBatch(ids);
    
}
    // 获取所有Faculty
    @GetMapping
    @Operation(summary = "获取所有Faculty")
    public Result<?> getAll() {
        LOGGER.info("GET ALL");
        return facultyService.getAll();
    }

    // 创建新的Faculty
    @PostMapping
    @Operation(summary = "创建新的Faculty")
    public Result<?> create(@RequestBody Faculty entity) {
        LOGGER.info("POST Faculty: " + entity);
        return facultyService.create(entity);
    }

    // 更新现有的Faculty
    @PutMapping("/{id}")
    @Operation(summary = "更新现有的Faculty")
    public Result<?> updatebyId(@PathVariable Long id, @RequestBody Faculty entity) {
        entity.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT Faculty ID: " + id + ", entity: " + entity);
        return facultyService.updateById(entity.getId(),entity);
    }

    // 删除指定ID的Faculty
    @DeleteMapping("/{id}")
    @Operation(summary = "删除指定ID的Faculty")
    public Result<?> deleteById(@PathVariable int id) {
        LOGGER.info("DELETE Faculty ID: " + id);
        return facultyService.deleteById(id);
    }

    // 分页查询Faculty
    @GetMapping("/page")
    @Operation(summary = "分页查询Faculty列表")
    public Result<?> getByPage(
                             @RequestParam(defaultValue = "1") Integer currentPage, 
                             @RequestParam(defaultValue = "10") Integer size,
                             @RequestParam(defaultValue = "") String name) {
        return Result.success(facultyService.getByPage(currentPage,size,name));
    }
}
