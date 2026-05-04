package org.example.springboot.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import io.swagger.v3.oas.annotations.Operation;
import org.example.springboot.common.Result;
import org.example.springboot.entity.Equipment;
import org.example.springboot.entity.MaintenanceRecord;
import org.example.springboot.entity.User;
import org.example.springboot.mapper.EquipmentMapper;
import org.example.springboot.mapper.MaintenanceRecordMapper;
import org.example.springboot.mapper.UserMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class MaintenanceRecordService {

    private static final Logger LOGGER = LoggerFactory.getLogger(MaintenanceRecordService.class);

    @Autowired
    private MaintenanceRecordMapper maintenanceRecordMapper;
    @Autowired
    private UserMapper userMapper;
    @Autowired
    private EquipmentMapper equipmentMapper;
    public Result<?> getById(int id) {
        LOGGER.info("GET BY ID: " + id);
        MaintenanceRecord maintenanceRecord = maintenanceRecordMapper.selectById(id);
        if (maintenanceRecord != null) {
            return Result.success(maintenanceRecord);
        } else {
            return Result.error("-1", "获取失败");
        }
    }

    public Result<?> deleteBatch(List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        int res = maintenanceRecordMapper.deleteBatchIds(ids);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }

    public Result<?> getAll() {
        List<MaintenanceRecord> maintenanceRecordList = maintenanceRecordMapper.selectList(null);
        LOGGER.info("GET ALL " + maintenanceRecordList);
        return Result.success(maintenanceRecordList);
    }
    @Transactional
    public Result<?> create( MaintenanceRecord maintenanceRecord ) {
        LOGGER.info("POST maintenanceRecord: " + maintenanceRecord);
        // 获取equipment
        Equipment equipment = equipmentMapper.selectById(maintenanceRecord.getEquipmentId());
        if (equipment == null) {
            return Result.error("-1", "设备不存在");
        }
        // 获取equipment的status
        equipment.setAvailableCount(equipment.getAvailableCount() - maintenanceRecord.getQuantity());
        equipment.setUnderRepairCount(equipment.getUnderRepairCount() + maintenanceRecord.getQuantity());
        equipmentMapper.updateById(equipment);
      
        int res = maintenanceRecordMapper.insert(maintenanceRecord);
        if (res > 0) {
            return Result.success(maintenanceRecord);
        } else {
            return Result.error("-1", "创建失败");
        }
    }

    @Transactional
    public Result<?> updateById( Long id,  MaintenanceRecord maintenanceRecord) {
        // 获取原本的equipment
        Equipment equipment = equipmentMapper.selectById(maintenanceRecord.getEquipmentId());
        if (equipment == null) {
            return Result.error("-1", "设备不存在");
        }
        // 获取原本的maintenanceRecord
        MaintenanceRecord originalMaintenanceRecord = maintenanceRecordMapper.selectById(id);
        if (originalMaintenanceRecord == null) {
            return Result.error("-1", "维修记录不存在");
        }
        //获取原来和当前的记录的successCount差值
        int successCountDiff = (maintenanceRecord.getSuccessCount() == null ? 0 : maintenanceRecord.getSuccessCount()) - 
                              (originalMaintenanceRecord.getSuccessCount() == null ? 0 : originalMaintenanceRecord.getSuccessCount());
        // 更新equipment的status
        equipment.setAvailableCount(equipment.getAvailableCount() + successCountDiff);
        equipment.setUnderRepairCount(equipment.getUnderRepairCount() - successCountDiff);
        equipmentMapper.updateById(equipment);
        maintenanceRecord.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT maintenanceRecord ID: " + id + ", maintenanceRecord: " + maintenanceRecord);
        int res = maintenanceRecordMapper.updateById(maintenanceRecord);
        if (res > 0) {
            return Result.success(maintenanceRecord);
        } else {
            return Result.error("-1", "更新失败");
        }
    }

    public Result<?> deleteById(int id) {
        LOGGER.info("DELETE maintenanceRecord ID: " + id);
        int res = maintenanceRecordMapper.deleteById(id);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }
    // 根据equipmentId查询maintenanceRecord
    public Result<?> isExistPendingRecord(Long equipmentId) {
        // 查询maintenanceRecord表，根据equipmentId查询，maintenanceStatus为PENDING的记录
        List<MaintenanceRecord> maintenanceRecordList = maintenanceRecordMapper.selectList(Wrappers.lambdaQuery(MaintenanceRecord.class).eq(MaintenanceRecord::getEquipmentId, equipmentId).eq(MaintenanceRecord::getMaintenanceStatus, "PENDING"));
        if (maintenanceRecordList.size() > 0) {
            return Result.success(true);
        } else {
            return Result.success(false);
        }
    }


    // 分页查询maintenanceRecord
    @Operation(summary = "分页查询maintenanceRecord列表")
    public Page<?> getByPage(
                             Integer currentPage, 
                           Integer size,
                           String equipmentNameModel,
                           String maintenanceStatus,String userId) {
        LambdaQueryWrapper<MaintenanceRecord> queryWrapper = Wrappers.lambdaQuery();
        if (StringUtils.isNotEmpty(equipmentNameModel)) {
            // queryWrapper.eq(MaintenanceRecord::getEquipmentNameModel, equipmentNameModel);
            // equipmentNameModel对应equipment表的nameModel，所以需要查询equipment表，MaintenanceRecord表的equipmentId对应equipment表的id
           List<Equipment> equipmentList = equipmentMapper.selectList(new LambdaQueryWrapper<Equipment>().like(Equipment::getNameModel, equipmentNameModel));
           if (equipmentList.size() > 0) {
            // 查找所有符合条件的maintenanceRecord
            // 提取equipmentList中所有id
            List<Long> equipmentIds = equipmentList.stream().map(Equipment::getId).collect(Collectors.toList());
            queryWrapper.in(MaintenanceRecord::getEquipmentId, equipmentIds);
           }

        }
        if (StringUtils.isNotEmpty(userId)) {
            queryWrapper.eq(MaintenanceRecord::getUserId, userId);
        }
        if (StringUtils.isNotEmpty(maintenanceStatus)) {
            queryWrapper.eq(MaintenanceRecord::getMaintenanceStatus, maintenanceStatus);
        }

        Page<MaintenanceRecord> maintenanceRecordPage = maintenanceRecordMapper.selectPage(new Page<MaintenanceRecord>(currentPage, size), queryWrapper);
       List<MaintenanceRecord> maintenanceRecords = maintenanceRecordPage.getRecords();
       for (MaintenanceRecord maintenanceRecord : maintenanceRecords) {
        User user = userMapper.selectById(maintenanceRecord.getUserId());
        maintenanceRecord.setUser(user);
        Equipment equipment = equipmentMapper.selectById(maintenanceRecord.getEquipmentId());
        maintenanceRecord.setEquipment(equipment);
       }
       return maintenanceRecordPage;
    }
}
