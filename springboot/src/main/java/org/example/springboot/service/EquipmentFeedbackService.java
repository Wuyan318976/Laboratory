package org.example.springboot.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import io.swagger.v3.oas.annotations.Operation;
import org.example.springboot.common.Result;
import org.example.springboot.entity.Equipment;
import org.example.springboot.entity.EquipmentFeedback;
import org.example.springboot.entity.User;
import org.example.springboot.mapper.EquipmentFeedbackMapper;
import org.example.springboot.mapper.EquipmentMapper;
import org.example.springboot.mapper.UserMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class EquipmentFeedbackService {

    private static final Logger LOGGER = LoggerFactory.getLogger(EquipmentFeedbackService.class);

    @Autowired
    private EquipmentFeedbackMapper equipmentFeedbackMapper;
    @Autowired
    private UserMapper userMapper;
    @Autowired
    private EquipmentMapper equipmentMapper;
    public Result<?> getById(int id) {
        LOGGER.info("GET BY ID: " + id);
        EquipmentFeedback equipmentFeedback = equipmentFeedbackMapper.selectById(id);
        if (equipmentFeedback != null) {
            return Result.success(equipmentFeedback);
        } else {
            return Result.error("-1", "获取失败");
        }
    }

    public Result<?> deleteBatch(List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        int res = equipmentFeedbackMapper.deleteBatchIds(ids);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }

    public Result<?> getAll() {
        List<EquipmentFeedback> equipmentFeedbackList = equipmentFeedbackMapper.selectList(null);
        LOGGER.info("GET ALL " + equipmentFeedbackList);
        return Result.success(equipmentFeedbackList);
    }

    public Result<?> create( EquipmentFeedback equipmentFeedback ) {
        LOGGER.info("POST equipmentFeedback: " + equipmentFeedback);
        int res = equipmentFeedbackMapper.insert(equipmentFeedback);
        if (res > 0) {
            return Result.success(equipmentFeedback);
        } else {
            return Result.error("-1", "创建失败");
        }
    }

    public Result<?> updateById( Long id,  EquipmentFeedback equipmentFeedback) {
        equipmentFeedback.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT equipmentFeedback ID: " + id + ", equipmentFeedback: " + equipmentFeedback);
        int res = equipmentFeedbackMapper.updateById(equipmentFeedback);
        if (res > 0) {
            return Result.success(equipmentFeedback);
        } else {
            return Result.error("-1", "更新失败");
        }
    }

    public Result<?> deleteById(int id) {
        LOGGER.info("DELETE equipmentFeedback ID: " + id);
        int res = equipmentFeedbackMapper.deleteById(id);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }
    public Result<?> isExistRecordByEquipmentApplicationId(Long equipmentApplicationId) {
        // 根据equipmentApplicationId查询equipmentFeedback
        List<EquipmentFeedback> equipmentFeedbackList = equipmentFeedbackMapper.selectList(Wrappers.lambdaQuery(EquipmentFeedback.class).eq(EquipmentFeedback::getEquipmentApplicationId, equipmentApplicationId));
        if (equipmentFeedbackList.size() > 0) {
            return Result.success(true);
        } else {
            return Result.success(false);
        }
    }

    // 分页查询equipmentFeedback
    @Operation(summary = "分页查询equipmentFeedback列表")
    public Page<?> getByPage(
                             Integer currentPage, 
                           Integer size,
                           String equipmentNameModel,
                           String userId,
                           String replyUserId) {
        LambdaQueryWrapper<EquipmentFeedback> queryWrapper = Wrappers.lambdaQuery();
        if (StringUtils.isNotEmpty(equipmentNameModel)) {
            // queryWrapper.eq(EquipmentFeedback::getEquipmentNameModel, equipmentNameModel);
            // equipmentNameModel对应equipment表的nameModel，所以需要查询equipment表，EquipmentFeedback表的equipmentId对应equipment表的id
           List<Equipment> equipmentList = equipmentMapper.selectList(new LambdaQueryWrapper<Equipment>().like(Equipment::getNameModel, equipmentNameModel));
           if (equipmentList.size() > 0) {
            // 查找所有符合条件的EquipmentFeedback
            // 提取equipmentList中所有id
            List<Long> equipmentIds = equipmentList.stream().map(Equipment::getId).collect(Collectors.toList());
            queryWrapper.in(EquipmentFeedback::getEquipmentId, equipmentIds);
           }
           else{
                // 没有找到对应的equipment,返回空
                return new Page<>(0,0,0);
           }

        }
        if (StringUtils.isNotEmpty(userId)) {
            queryWrapper.eq(EquipmentFeedback::getUserId, userId);
        }
        if (StringUtils.isNotEmpty(replyUserId)) {
            queryWrapper.and(wrapper -> wrapper
                .eq(EquipmentFeedback::getReplyUserId, replyUserId)
                .or()
                .isNull(EquipmentFeedback::getReplyUserId));
        }
        Page<EquipmentFeedback> equipmentFeedbackPage = equipmentFeedbackMapper.selectPage(new Page<EquipmentFeedback>(currentPage, size), queryWrapper);
        List<EquipmentFeedback> equipmentFeedbackList = equipmentFeedbackPage.getRecords();
        for (EquipmentFeedback equipmentFeedback : equipmentFeedbackList) {
            User user = userMapper.selectById(equipmentFeedback.getUserId());
            equipmentFeedback.setUser(user);
            Equipment equipment = equipmentMapper.selectById(equipmentFeedback.getEquipmentId());
            equipmentFeedback.setEquipment(equipment);
            User replyUser = userMapper.selectById(equipmentFeedback.getReplyUserId());
            equipmentFeedback.setReplyUser(replyUser);
        }
        return equipmentFeedbackPage;
    }
}
