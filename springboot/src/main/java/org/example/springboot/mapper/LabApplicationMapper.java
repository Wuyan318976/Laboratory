package org.example.springboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import org.example.springboot.entity.LabApplication;

@Mapper
public interface LabApplicationMapper extends BaseMapper<LabApplication> {
}
