package org.example.springboot.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import io.swagger.v3.oas.annotations.Operation;
import org.example.springboot.common.Result;
import org.example.springboot.entity.Equipment;
import org.example.springboot.entity.EquipmentApplication;
import org.example.springboot.entity.User;
import org.example.springboot.mapper.EquipmentApplicationMapper;
import org.example.springboot.mapper.EquipmentMapper;
import org.example.springboot.mapper.UserMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.stream.Collectors;

@Service
public class EquipmentApplicationService {

    private static final Logger LOGGER = LoggerFactory.getLogger(EquipmentApplicationService.class);
    private static final List<String> EQUIPMENT_APPLY_PERIODS = Arrays.asList(
            "08:40-09:40",
            "10:00-11:40",
            "14:00-15:40",
            "16:00-17:40",
            "19:00-20:40"
    );

    @Autowired
    private EquipmentApplicationMapper equipmentApplicationMapper;
    @Autowired
    private UserMapper userMapper;
    @Autowired
    private EquipmentMapper equipmentMapper;

    public Result<?> getById(int id) {
        LOGGER.info("GET BY ID: " + id);
        EquipmentApplication equipmentApplication = equipmentApplicationMapper.selectById(id);
        if (equipmentApplication != null) {
            return Result.success(equipmentApplication);
        } else {
            return Result.error("-1", "获取失败");
        }
    }

    public Result<?> deleteBatch(List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        int res = equipmentApplicationMapper.deleteBatchIds(ids);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }

    public Result<?> getAll() {
        List<EquipmentApplication> equipmentApplicationList = equipmentApplicationMapper.selectList(null);
        LOGGER.info("GET ALL " + equipmentApplicationList);
        return Result.success(equipmentApplicationList);
    }

    public Result<?> create(EquipmentApplication equipmentApplication) {
        LOGGER.info("POST equipmentApplication: " + equipmentApplication);
        if (!EQUIPMENT_APPLY_PERIODS.contains(equipmentApplication.getApplyPeriod())) {
            return Result.error("-1", "申请时间段不合法");
        }
        int res = equipmentApplicationMapper.insert(equipmentApplication);
        if (res > 0) {
            return Result.success(equipmentApplication);
        } else {
            return Result.error("-1", "创建失败");
        }
    }

    public Result<?> updateById(Long id, EquipmentApplication equipmentApplication) {
        equipmentApplication.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT equipmentApplication ID: " + id + ", equipmentApplication: " + equipmentApplication);
        int res = equipmentApplicationMapper.updateById(equipmentApplication);
        if (res > 0) {
            return Result.success(equipmentApplication);
        } else {
            return Result.error("-1", "更新失败");
        }
    }

    public Result<?> deleteById(int id) {
        LOGGER.info("DELETE equipmentApplication ID: " + id);
        int res = equipmentApplicationMapper.deleteById(id);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }

    // 根据equipmentId和applyDate查询可用设备，返回[{period:'上午',count:count},{period:'下午',count:count},{period:'晚上',count:count}]
    public Result<?> getAvailableEquipment(int equipmentId, LocalDate applyDate) {
        Equipment equipment = equipmentMapper.selectById(equipmentId);

        List<EquipmentApplication> equipmentApplicationList = equipmentApplicationMapper.selectList(Wrappers.lambdaQuery(EquipmentApplication.class)
                .eq(EquipmentApplication::getEquipmentId, equipmentId)
                .eq(EquipmentApplication::getApplyDate, applyDate));
        // 去除状态为APPROVED，PENDING的申请记录
        equipmentApplicationList = equipmentApplicationList.stream()
                .filter(equipmentApplication -> Objects.equals(equipmentApplication.getStatus(), "APPROVED") || Objects.equals(equipmentApplication.getStatus(), "PENDING"))
                .toList();
        // 计算每个时间段可用设备数量
        Map<String, Integer> availableEquipmentMap = new LinkedHashMap<>();
        for (String period : EQUIPMENT_APPLY_PERIODS) {
            int usedCount = equipmentApplicationList.stream()
                    .filter(equipmentApplication -> Objects.equals(equipmentApplication.getApplyPeriod(), period))
                    .map(EquipmentApplication::getQuantity)
                    .reduce(0, Integer::sum);
            availableEquipmentMap.put(period, equipment.getAvailableCount() - usedCount);
        }
        return Result.success(availableEquipmentMap);
    }

    // 分页查询equipmentApplication
    @Operation(summary = "分页查询equipmentApplication列表")
    public Page<?> getByPage(
            Integer currentPage,
            Integer size,
            String equipmentNameModel,
            String status,
            String userId) {
        LambdaQueryWrapper<EquipmentApplication> queryWrapper = Wrappers.lambdaQuery();
        if (StringUtils.isNotEmpty(status)) {
            queryWrapper.eq(EquipmentApplication::getStatus, status);
        }
        if (StringUtils.isNotEmpty(userId)) {
            queryWrapper.eq(EquipmentApplication::getUserId, userId);
        }
        if (StringUtils.isNotEmpty(equipmentNameModel)) {
            // equipmentNameModel对应equipment表的nameModel，所以需要查询equipment表，EquipmentApplication表的equipmentId对应equipment表的id
            List<Equipment> equipmentList = equipmentMapper.selectList(new LambdaQueryWrapper<Equipment>().like(Equipment::getNameModel, equipmentNameModel));
            if (equipmentList.size() > 0) {
                // 查找所有符合条件的EquipmentApplication
                // 提取equipmentList中所有id
                List<Long> equipmentIds = equipmentList.stream().map(Equipment::getId).collect(Collectors.toList());
                queryWrapper.in(EquipmentApplication::getEquipmentId, equipmentIds);
            } else {
                // 没有找到对应的equipment,返回空
                return new Page<>(0, 0, 0);
            }
        }

        Page<EquipmentApplication> equipmentApplicationPage = equipmentApplicationMapper.selectPage(new Page<EquipmentApplication>(currentPage, size), queryWrapper);
        //    填充user
        List<EquipmentApplication> equipmentApplications = equipmentApplicationPage.getRecords();
        for (EquipmentApplication equipmentApplication : equipmentApplications) {
            User user = userMapper.selectById(equipmentApplication.getUserId());
            equipmentApplication.setUser(user);

            Equipment equipment = equipmentMapper.selectById(equipmentApplication.getEquipmentId());
            equipmentApplication.setEquipment(equipment);
        }
        return equipmentApplicationPage;
    }
}
