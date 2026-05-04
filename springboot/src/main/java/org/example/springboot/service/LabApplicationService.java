package org.example.springboot.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import io.swagger.v3.oas.annotations.Operation;
import org.example.springboot.common.Result;
import org.example.springboot.entity.LabApplication;
import org.example.springboot.entity.Laboratory;
import org.example.springboot.entity.User;
import org.example.springboot.mapper.LabApplicationMapper;
import org.example.springboot.mapper.LaboratoryMapper;
import org.example.springboot.mapper.UserMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;

@Service
public class LabApplicationService {

    private static final Logger LOGGER = LoggerFactory.getLogger(LabApplicationService.class);
    private static final List<String> LAB_APPLY_PERIODS = Arrays.asList(
            "08:40-09:40",
            "10:00-11:40",
            "14:00-15:40",
            "16:00-17:40",
            "19:00-20:40"
    );

    @Autowired
    private LabApplicationMapper labApplicationMapper;

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private LaboratoryMapper laboratoryMapper;

    public Result<?> getById(int id) {
        LOGGER.info("GET BY ID: " + id);
        LabApplication labApplication = labApplicationMapper.selectById(id);
        if (labApplication != null) {
            return Result.success(labApplication);
        } else {
            return Result.error("-1", "获取失败");
        }
    }

    public Result<?> deleteBatch(List<Integer> ids) {
        LOGGER.info("DELETE BATCH IDS: " + ids);
        int res = labApplicationMapper.deleteBatchIds(ids);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }

    public Result<?> getAll() {
        List<LabApplication> labApplicationList = labApplicationMapper.selectList(null);
        LOGGER.info("GET ALL " + labApplicationList);
        return Result.success(labApplicationList);
    }

    public Result<?> create( LabApplication labApplication ) {
        LOGGER.info("POST labApplication: " + labApplication);
        if (!LAB_APPLY_PERIODS.contains(labApplication.getApplyPeriod())) {
            return Result.error("-1", "申请时间段不合法");
        }
        int res = labApplicationMapper.insert(labApplication);
        if (res > 0) {
            return Result.success(labApplication);
        } else {
            return Result.error("-1", "创建失败");
        }
    }

    public Result<?> updateById( Long id,  LabApplication labApplication) {
        labApplication.setId(id); // 确保更新时使用正确的ID
        LOGGER.info("PUT labApplication ID: " + id + ", labApplication: " + labApplication);
        int res = labApplicationMapper.updateById(labApplication);
        if (res > 0) {
            return Result.success(labApplication);
        } else {
            return Result.error("-1", "更新失败");
        }
    }

    public Result<?> deleteById(int id) {
        LOGGER.info("DELETE labApplication ID: " + id);
        int res = labApplicationMapper.deleteById(id);
        if (res > 0) {
            return Result.success();
        } else {
            return Result.error("-1", "删除失败");
        }
    }

    public Result<?> getAvailablePeriods(int labId, LocalDate applyDate) {
        // 获取实验室的可用时间段
        // 获取实验室的申请记录
        List<LabApplication> labApplications = labApplicationMapper.selectList(Wrappers.lambdaQuery(LabApplication.class)
            .eq(LabApplication::getLabId, labId)
            .eq(LabApplication::getApplyDate, applyDate));
            
            // 去除状态为APPROVED，PENDING的申请记录
        labApplications = labApplications.stream()
            .filter(labApplication -> Objects.equals(labApplication.getStatus(), "APPROVED") || Objects.equals(labApplication.getStatus(), "PENDING"))
            .collect(Collectors.toList());
        // 获取已申请的时间段
        List<String> usedPeriods = labApplications.stream()
            .map(LabApplication::getApplyPeriod)
            .collect(Collectors.toList());
            LOGGER.info("usedP,{}",usedPeriods);
        // 创建新的可用时间段列表
        List<String> availablePeriods = new ArrayList<>(LAB_APPLY_PERIODS);
        availablePeriods.removeAll(usedPeriods);
            
        return Result.success(availablePeriods);
    }
    // 分页查询labApplication
    @Operation(summary = "分页查询labApplication列表")
    public Page<?> getByPage(String labId,
    String userId,
                             Integer currentPage, 
                           Integer size) {
        LambdaQueryWrapper<LabApplication> queryWrapper = Wrappers.lambdaQuery();
        if (StringUtils.isNotEmpty(labId)) {
            queryWrapper.eq(LabApplication::getLabId, labId);
        }
        if (StringUtils.isNotEmpty(userId)) {
            queryWrapper.eq(LabApplication::getUserId, userId);
        }
        // 填充user和lab
        Page<LabApplication> page = labApplicationMapper.selectPage(new Page<LabApplication>(currentPage, size), queryWrapper);
        List<LabApplication> labApplications = page.getRecords();
        for (LabApplication labApplication : labApplications) {
            User user = userMapper.selectById(labApplication.getUserId());
            labApplication.setUser(user);
            Laboratory lab = laboratoryMapper.selectById(labApplication.getLabId());
            labApplication.setLab(lab);
        }
        return page;
    }
}
