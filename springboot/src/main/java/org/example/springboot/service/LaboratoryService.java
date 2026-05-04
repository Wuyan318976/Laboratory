package org.example.springboot.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import io.swagger.v3.oas.annotations.Operation;
import org.example.springboot.common.Result;
import org.example.springboot.entity.Faculty;
import org.example.springboot.entity.LabApplication;
import org.example.springboot.entity.Laboratory;
import org.example.springboot.entity.User;
import org.example.springboot.mapper.FacultyMapper;
import org.example.springboot.mapper.LaboratoryMapper;
import org.example.springboot.mapper.UserMapper;
import org.example.springboot.mapper.LabApplicationMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.util.Arrays;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
public class LaboratoryService {

    private static final Logger LOGGER = LoggerFactory.getLogger(LaboratoryService.class);

    @Autowired
    private LaboratoryMapper laboratoryMapper;
    @Autowired
    private UserMapper userMapper;
    @Autowired
    private FacultyMapper facultyMapper;



    public Result<?> getById(int id) {
        LOGGER.info("GET BY ID: " + id);
        Laboratory laboratory = laboratoryMapper.selectById(id);
        if (laboratory != null) {
            return Result.success(laboratory);
        } else {
            return Result.error("-1", "获取失败");
        }
    }

    public Result<?> deleteBatch(List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        int res = laboratoryMapper.deleteBatchIds(ids);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }

    public Result<?> getAll() {
        List<Laboratory> laboratoryList = laboratoryMapper.selectList(null);
        LOGGER.info("GET ALL " + laboratoryList);
        return Result.success(laboratoryList);
    }

    public Result<?> create( Laboratory laboratory ) {
        LOGGER.info("POST laboratory: " + laboratory);
        int res = laboratoryMapper.insert(laboratory);
        if (res > 0) {
            return Result.success(laboratory);
        } else {
            return Result.error("-1", "创建失败");
        }
    }

    public Result<?> updateById( Long id,  Laboratory laboratory) {
        laboratory.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT laboratory ID: " + id + ", laboratory: " + laboratory);
        int res = laboratoryMapper.updateById(laboratory);
        if (res > 0) {
            return Result.success(laboratory);
        } else {
            return Result.error("-1", "更新失败");
        }
    }

    public Result<?> deleteById(int id) {
        LOGGER.info("DELETE laboratory ID: " + id);
        int res = laboratoryMapper.deleteById(id);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }

    public Result<?> uploadImage(MultipartFile file) {
        if (file == null || file.isEmpty()) {
            return Result.error("-1", "上传文件不能为空");
        }
        String originalFilename = file.getOriginalFilename();
        String suffix = "";
        if (originalFilename != null && originalFilename.contains(".")) {
            suffix = originalFilename.substring(originalFilename.lastIndexOf("."));
        }
        String filename = UUID.randomUUID().toString().replace("-", "") + suffix;
        Path saveDir = Paths.get(System.getProperty("user.dir"), "img");
        try {
            Files.createDirectories(saveDir);
            Path targetPath = saveDir.resolve(filename);
            file.transferTo(targetPath.toFile());
            return Result.success("/img/" + filename);
        } catch (IOException e) {
            LOGGER.error("实验室图片上传失败", e);
            return Result.error("-1", "图片上传失败");
        }
    }
 

    // 分页查询laboratory
    @Operation(summary = "分页查询laboratory列表")
    public Page<?> getByPage(
                             String name,
                             Integer facultyId,
                             Integer currentPage, 
                           Integer size) {
        LambdaQueryWrapper<Laboratory> queryWrapper = Wrappers.lambdaQuery();
        if (StringUtils.isNotEmpty(name)) {
            queryWrapper.like(Laboratory::getName, name);
        }
        if (facultyId != null) {
            queryWrapper.eq(Laboratory::getFacultyId, facultyId);
        }
        Page<Laboratory> page = laboratoryMapper.selectPage(new Page<Laboratory>(currentPage, size), queryWrapper);
        List<Laboratory> laboratories = page.getRecords();
        for (Laboratory laboratory : laboratories) {
            User admin = userMapper.selectById(laboratory.getAdminId());
            laboratory.setAdmin(admin);
            Faculty faculty = facultyMapper.selectById(laboratory.getFacultyId());
            laboratory.setFaculty(faculty);
        }
        return page;
    }
}
