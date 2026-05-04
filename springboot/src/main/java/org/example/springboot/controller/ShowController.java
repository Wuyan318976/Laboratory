package org.example.springboot.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import jakarta.annotation.Resource;
import org.example.springboot.common.Result;
import org.example.springboot.entity.Card;
import org.example.springboot.entity.Equipment;
import org.example.springboot.entity.Faculty;
import org.example.springboot.entity.Laboratory;
import org.example.springboot.mapper.*;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/show")
public class ShowController {
    private static final Logger LOGGER = LoggerFactory.getLogger(ShowController.class);
    @Resource
    private EquipmentMapper equipmentMapper;

    @Resource
    private EquipmentApplicationMapper equipmentApplicationMapper;

    @Resource
    private LaboratoryMapper laboratoryMapper;

    @Resource
    private EquipmentCategoryMapper equipmentCategoryMapper;

    @Resource
    private FacultyMapper facultyMapper;

    @GetMapping("/getCardData")
    public Result<?> getCardData() {
        // 获取可用设备总数
        List<Equipment> availableEquipmentList = equipmentMapper.selectList(null);
        Long availableCount= 0L;
        for (Equipment equipment : availableEquipmentList) {
            availableCount+=equipment.getAvailableCount();
        }
       
        // 获取实验室总数
        Long laboratoryCount = laboratoryMapper.selectCount(null);
        // 获取设备申请总数
        Long equipmentApplicationCount = equipmentApplicationMapper.selectCount(null);

        // 获取设备种类总数
        Long equipmentCategoryCount = equipmentCategoryMapper.selectCount(null);
        Card card = new Card();
        card.setAvailableEquipmentCount(availableCount);
        card.setLabCount(laboratoryCount);
        card.setApplicationCount(equipmentApplicationCount);
        card.setEquipmentCategoryCount(equipmentCategoryCount);
        return Result.success(card);
    }   

    // 获取不同实验室可用设备总数，以{实验室名称:可用设备总数}的形式返回
    @GetMapping("/getAvailableLaboratoryEquipmentCount")
    public Result<?> getAvailableLaboratoryEquipmentCount() {

        List<Laboratory> laboratoryList = laboratoryMapper.selectList(null);
        
        // 创建结果Map存储实验室名称和对应的可用设备数
        Map<String, Integer> result = new HashMap<>();
        
        // 遍历每个实验室
        for (Laboratory lab : laboratoryList) {
            // 查询该实验室的所有设备
            List<Equipment> equipmentList = equipmentMapper.selectList(
                new LambdaQueryWrapper<Equipment>()
                    .eq(Equipment::getLabId, lab.getId())
            );
            
            // 计算该实验室的可用设备总数
            int availableCount = 0;
            for (Equipment equipment : equipmentList) {
                availableCount += equipment.getAvailableCount() != null ? equipment.getAvailableCount() : 0;
            }
            
            // 将实验室名称和可用设备数添加到结果Map中
            result.put(lab.getName(), availableCount);
        }
        
        return Result.success(result);
    }

    // 获取不同状态的设备总数，以['可用设备数','维修中设备数','报废设备数']的形式返回
    @GetMapping("/getEquipmentStatusCount")
    public Result<?> getEquipmentStatusCount() {
        // 获取所有设备
        List<Equipment> equipmentList = equipmentMapper.selectList(null);
        // 创建结果数组存储不同状态的设备数
        int[] result = new int[3];
        // 遍历每个设备
        int availableCount=0;
        int underRepairCount=0;
        int outOfServiceCount=0;
        for (Equipment equipment : equipmentList) {
            availableCount+=equipment.getAvailableCount();
            underRepairCount+=equipment.getUnderRepairCount();
            outOfServiceCount+=equipment.getOutOfServiceCount();
        }
        result[0]=availableCount;
        result[1]=underRepairCount;
        result[2]=outOfServiceCount;
        return Result.success(result);
    }

    // 获取不同学院实验室数量，以{学院名称:实验室数量}的形式返回
    @GetMapping("/getCollegeLaboratoryCount")
    public Result<?> getCollegeLaboratoryCount() {
    List<Faculty> facultyList = facultyMapper.selectList(null);
    Map<String, Integer> result = new HashMap<>();
    for (Faculty faculty : facultyList) {
        List<Laboratory> laboratoryList = laboratoryMapper.selectList(
            new LambdaQueryWrapper<Laboratory>()
                .eq(Laboratory::getFacultyId, faculty.getId())
        );
        result.put(faculty.getName(), laboratoryList.size());
    }

    
        return Result.success(result);
    }
 
}

