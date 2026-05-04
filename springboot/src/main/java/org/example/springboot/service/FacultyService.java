package org.example.springboot.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import io.swagger.v3.oas.annotations.Operation;
import org.example.springboot.common.Result;
import org.example.springboot.entity.Faculty;
import org.example.springboot.mapper.FacultyMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
@Service
public class FacultyService {

    private static final Logger LOGGER = LoggerFactory.getLogger(FacultyService.class);

    @Autowired
    private FacultyMapper facultyMapper;

    public Result<?> getById(int id) {
        LOGGER.info("GET BY ID: " + id);
        Faculty faculty = facultyMapper.selectById(id);
        if (faculty != null) {
            return Result.success(faculty);
        } else {
            return Result.error("-1", "获取失败");
        }
    }

    public Result<?> deleteBatch(List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        int res = facultyMapper.deleteBatchIds(ids);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }

    public Result<?> getAll() {
        List<Faculty> facultyList = facultyMapper.selectList(null);
        LOGGER.info("GET ALL " + facultyList);
        return Result.success(facultyList);
    }

    public Result<?> create( Faculty faculty ) {
        LOGGER.info("POST faculty: " + faculty);
        int res = facultyMapper.insert(faculty);
        if (res > 0) {
            return Result.success(faculty);
        } else {
            return Result.error("-1", "创建失败");
        }
    }

    public Result<?> updateById( Long id,  Faculty faculty) {
        faculty.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT faculty ID: " + id + ", faculty: " + faculty);
        int res = facultyMapper.updateById(faculty);
        if (res > 0) {
            return Result.success(faculty);
        } else {
            return Result.error("-1", "更新失败");
        }
    }

    public Result<?> deleteById(int id) {
        LOGGER.info("DELETE faculty ID: " + id);
        int res = facultyMapper.deleteById(id);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }


    // 分页查询faculty
    @Operation(summary = "分页查询faculty列表")
    public Page<?> getByPage(
                             Integer currentPage, 
                           Integer size,
                           String name) {
        LambdaQueryWrapper<Faculty> queryWrapper = Wrappers.lambdaQuery();
        if (StringUtils.isNotEmpty(name)) {
            queryWrapper.like(Faculty::getName, name);

        }
      
        
        return facultyMapper.selectPage(new Page<Faculty>(currentPage, size), queryWrapper);
    }
}
