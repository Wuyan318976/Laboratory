package org.example.springboot.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import io.swagger.v3.oas.annotations.Operation;
import org.example.springboot.common.Result;
import org.example.springboot.entity.EquipmentCategory;
import org.example.springboot.mapper.EquipmentCategoryMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
@Service
public class EquipmentCategoryService {

    private static final Logger LOGGER = LoggerFactory.getLogger(EquipmentCategoryService.class);

    @Autowired
    private EquipmentCategoryMapper equipmentCategoryMapper;

    public Result<?> getById(int id) {
        LOGGER.info("GET BY ID: " + id);
        EquipmentCategory equipmentCategory = equipmentCategoryMapper.selectById(id);
        if (equipmentCategory != null) {
            return Result.success(equipmentCategory);
        } else {
            return Result.error("-1", "获取失败");
        }
    }

    public Result<?> deleteBatch(List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        int res = equipmentCategoryMapper.deleteBatchIds(ids);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }

    public Result<?> getAll() {
        List<EquipmentCategory> equipmentCategoryList = equipmentCategoryMapper.selectList(null);
        LOGGER.info("GET ALL " + equipmentCategoryList);
        return Result.success(equipmentCategoryList);
    }

    public Result<?> create( EquipmentCategory equipmentCategory ) {
        LOGGER.info("POST equipmentCategory: " + equipmentCategory);
        int res = equipmentCategoryMapper.insert(equipmentCategory);
        if (res > 0) {
            return Result.success(equipmentCategory);
        } else {
            return Result.error("-1", "创建失败");
        }
    }

    public Result<?> updateById( Long id,  EquipmentCategory equipmentCategory) {
        equipmentCategory.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT equipmentCategory ID: " + id + ", equipmentCategory: " + equipmentCategory);
        int res = equipmentCategoryMapper.updateById(equipmentCategory);
        if (res > 0) {
            return Result.success(equipmentCategory);
        } else {
            return Result.error("-1", "更新失败");
        }
    }

    public Result<?> deleteById(int id) {
        LOGGER.info("DELETE equipmentCategory ID: " + id);
        int res = equipmentCategoryMapper.deleteById(id);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }


    // 分页查询equipmentCategory
    @Operation(summary = "分页查询equipmentCategory列表")
    public Page<?> getByPage(
                             String name,
                             Integer currentPage, 
                           Integer size) {
        LambdaQueryWrapper<EquipmentCategory> queryWrapper = Wrappers.lambdaQuery();
        if (StringUtils.isNotEmpty(name)) {
            queryWrapper.like(EquipmentCategory::getName, name);
        }

        return equipmentCategoryMapper.selectPage(new Page<EquipmentCategory>(currentPage, size), queryWrapper);
    }
}
