package org.example.springboot.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import io.swagger.v3.oas.annotations.Operation;
import org.example.springboot.common.Result;
import org.example.springboot.entity.Equipment;
import org.example.springboot.entity.EquipmentCategory;
import org.example.springboot.entity.Laboratory;
import org.example.springboot.entity.User;
import org.example.springboot.mapper.EquipmentCategoryMapper;
import org.example.springboot.mapper.EquipmentMapper;
import org.example.springboot.mapper.LaboratoryMapper;
import org.example.springboot.mapper.UserMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class EquipmentService {

    private static final Logger LOGGER = LoggerFactory.getLogger(EquipmentService.class);

    @Autowired
    private EquipmentMapper equipmentMapper;

    @Autowired
    private EquipmentCategoryMapper equipmentCategoryMapper;

    @Autowired
    private LaboratoryMapper laboratoryMapper;
    @Autowired
    private UserMapper userMapper;

    public Result<?> getById(int id) {
        LOGGER.info("GET BY ID: " + id);
        Equipment equipment = equipmentMapper.selectById(id);
        if (equipment != null) {
            return Result.success(equipment);
        } else {
            return Result.error("-1", "获取失败");
        }
    }

    public Result<?> deleteBatch(List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        int res = equipmentMapper.deleteBatchIds(ids);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }

    public Result<?> getAll() {
        List<Equipment> equipmentList = equipmentMapper.selectList(null);
        LOGGER.info("GET ALL " + equipmentList);
        return Result.success(equipmentList);
    }

    public Result<?> create(Equipment equipment) {
        LOGGER.info("POST equipment: " + equipment);
        int res = equipmentMapper.insert(equipment);
        if (res > 0) {
            return Result.success(equipment);
        } else {
            return Result.error("-1", "创建失败");
        }
    }

    public Result<?> updateById(Long id, Equipment equipment) {
        equipment.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT equipment ID: " + id + ", equipment: " + equipment);
        int res = equipmentMapper.updateById(equipment);
        if (res > 0) {
            return Result.success(equipment);
        } else {
            return Result.error("-1", "更新失败");
        }
    }

    public Result<?> deleteById(int id) {
        LOGGER.info("DELETE equipment ID: " + id);
        int res = equipmentMapper.deleteById(id);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }
    public Result<?> getByLabId(int labId) {
        List<Equipment> equipmentList = equipmentMapper.selectList(Wrappers.lambdaQuery(Equipment.class)
            .eq(Equipment::getLabId, labId));
        return Result.success(equipmentList);
    }   
    // 根据实验室id查询状态为AVAILABLE的实验器材
//    public Result<?> getAvailableByLabId(int labId) {
//        List<Equipment> equipmentList = equipmentMapper.selectList(Wrappers.lambdaQuery(Equipment.class)
//            .eq(Equipment::getLabId, labId)
//            .eq(Equipment::getStatus, "AVAILABLE"));
//        return Result.success(equipmentList);
//    }

    // 分页查询equipment
    @Operation(summary = "分页查询equipment列表")
    public Page<?> getByPage(String nameModel,
                             String labId,
                             String categoryId,

                             Integer currentPage,
                             Integer size) {
        LambdaQueryWrapper<Equipment> queryWrapper = Wrappers.lambdaQuery();
        // 填充category和lab
        if (StringUtils.isNotEmpty(nameModel)) {
            queryWrapper.like(Equipment::getNameModel, nameModel);
        }
        if (StringUtils.isNotEmpty(categoryId)) {
            queryWrapper.eq(Equipment::getCategoryId, categoryId);
        }
        if (StringUtils.isNotEmpty(labId)) {
            queryWrapper.eq(Equipment::getLabId, labId);
        }

        Page<Equipment> page = equipmentMapper.selectPage(new Page<Equipment>(currentPage, size), queryWrapper);
        // 根据nameModel填充count


        List<Equipment> equipments = page.getRecords();
        for (Equipment equipment : equipments) {
            EquipmentCategory category = equipmentCategoryMapper.selectById(equipment.getCategoryId());
            equipment.setCategory(category);
            Laboratory lab = laboratoryMapper.selectById(equipment.getLabId());
            Long adminId = lab.getAdminId();
            User admin = userMapper.selectById(adminId);
            lab.setAdmin(admin);
            equipment.setLab(lab);
        }
        return page;
    }

   
}
