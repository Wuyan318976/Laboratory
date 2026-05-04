<template>
  <div class="equipment-card-wrapper">
    <el-card class="equipment-card" shadow="hover">
      <div class="card-header">
        <div class="equipment-name">{{ equipment.nameModel }}</div>
        <el-tag
          size="small"
          :type="equipment.status === 'AVAILABLE' ? 'success' : 'danger'"
          effect="plain"
          class="status-tag"
        >
          {{ equipment.status | formatStatus }}
        </el-tag>
      </div>
      
      <div class="card-content">
        <div class="info-item">
          <div class="info-label">设备类别</div>
          <div class="info-value">{{ equipment.category.name }}</div>
        </div>
        
        <div class="info-item">
          <div class="info-label">所属实验室</div>
          <div class="info-value">{{ equipment.lab ? equipment.lab.name : '未分配实验室' }}</div>
        </div>
        
        <div class="info-item">
          <div class="info-label">负责人</div>
          <div class="info-value">{{ equipment.lab && equipment.lab.admin ? equipment.lab.admin.name : '未设置' }}</div>
        </div>
        
        <div class="info-item">
          <div class="info-label">可用设备数量</div>
          <div class="info-value highlight">{{ equipment.availableCount }}</div>
        </div>
      </div>
      
      <div class="card-footer">
        <el-button 
          type="text" 
          size="small" 
          icon="el-icon-view" 
          @click="detailDialogVisible = true"
          class="detail-button"
        >
          详细信息
        </el-button>
        
        <div class="action-buttons">
          <el-button 
            type="primary" 
            size="small" 
            icon="el-icon-document-add" 
            @click="openApplyDialog"
            :disabled="equipment.status === 'OUT_OF_SERVICE'"
            plain
            round
          >
            申请
          </el-button>
          
          <el-button 
            type="danger" 
            size="small" 
            icon="el-icon-warning-outline" 
            @click="openReportFaultDialog"
            :disabled="equipment.status === 'OUT_OF_SERVICE'"
            plain
            round
          >
            报修
          </el-button>
        </div>
      </div>
    </el-card>
    
    <!-- 详细信息对话框 -->
    <el-dialog 
      :visible.sync="detailDialogVisible" 
      title="设备详情" 
      width="50%" 
      @close="detailDialogVisible = false"
      class="custom-dialog"
      append-to-body
    >
      <el-descriptions border :column="2" class="detail-descriptions">
        <el-descriptions-item label="设备名称">{{ equipment.nameModel }}</el-descriptions-item>
        <el-descriptions-item label="设备类别">{{ equipment.category.name }}</el-descriptions-item>
        <el-descriptions-item label="制造商">{{ equipment.manufacturer }}</el-descriptions-item>
        <el-descriptions-item label="购买日期">{{ equipment.purchaseDate }}</el-descriptions-item>
        <el-descriptions-item label="购买价格">{{ equipment.price }}</el-descriptions-item>
        <el-descriptions-item label="所属实验室">{{ equipment.lab ? equipment.lab.name : '未分配实验室' }}</el-descriptions-item>
        <el-descriptions-item label="可用设备数量">{{ equipment.availableCount }}</el-descriptions-item>
        <el-descriptions-item label="负责人">{{ equipment.lab && equipment.lab.admin ? equipment.lab.admin.name : '未设置' }}</el-descriptions-item>
        <el-descriptions-item label="规格" :span="2">{{ equipment.specifications }}</el-descriptions-item>
        <el-descriptions-item label="设备描述" :span="2">{{ equipment.description }}</el-descriptions-item>
      </el-descriptions>
      
      <span slot="footer" class="dialog-footer">
        <el-button type="primary" @click="detailDialogVisible = false" round>关闭</el-button>
      </span>
    </el-dialog>

    <!-- 申请设备对话框 -->
    <el-dialog 
      title="申请设备" 
      :visible.sync="applyDialogVisible" 
      width="40%" 
      @close="resetApplyForm"
      class="custom-dialog"
      append-to-body
    >
      <el-form :model="applyForm" label-width="120px" class="application-form">
        <el-form-item label="设备名称">
          <el-input v-model="equipment.nameModel" disabled />
        </el-form-item>
        
        <el-form-item label="申请人">
          <el-input :value="userInfo.name || userInfo.username" disabled />
        </el-form-item>

        <el-form-item label="申请日期">
          <el-date-picker 
            v-model="applyForm.applyDate" 
            type="date" 
            placeholder="选择日期" 
            :picker-options="datePickerOptions" 
            value-format="yyyy-MM-dd"
            style="width: 100%"
            @change="fetchAvailablePeriods" 
          />
        </el-form-item>
        
        <el-form-item label="申请时间段">
          <el-select 
            v-model="applyForm.applyPeriod" 
            placeholder="选择时间段"
            style="width: 100%"
          >
            <el-option 
              v-for="period in availablePeriods" 
              :key="period" 
              :label="period | periodLabel" 
              :value="period" 
            />
          </el-select>
          
          <div class="available-quantity">
            <el-tag type="info" size="small">当前可用数量: {{ maxQuantity }}</el-tag>
          </div>
        </el-form-item>

        <el-form-item label="申请数量">
          <el-input-number 
            v-model="applyForm.quantity" 
            :min="1" 
            :max="maxQuantity" 
            :placeholder="`最大可申请数量: ${maxQuantity}`"
            style="width: 100%"
          />
        </el-form-item>

        <el-form-item label="申请理由">
          <el-input 
            type="textarea" 
            v-model="applyForm.reason" 
            rows="4" 
            placeholder="请输入申请理由" 
            :maxlength="500" 
            show-word-limit 
            resize="none" 
          />
        </el-form-item>
      </el-form>
      
      <span slot="footer" class="dialog-footer">
        <el-button @click="applyDialogVisible = false" round>取消</el-button>
        <el-button type="primary" @click="submitApplyForm" round>提交申请</el-button>
      </span>
    </el-dialog>

    <!-- 报修设备对话框 -->
    <el-dialog 
      title="报修设备" 
      :visible.sync="reportFaultDialogVisible" 
      width="40%" 
      @close="resetReportFaultForm"
      class="custom-dialog"
      append-to-body
    >
      <el-form :model="reportFaultForm" label-width="120px" class="application-form">
        <el-form-item label="设备名称">
          <el-input v-model="equipment.nameModel" disabled />
        </el-form-item>
        
        <el-form-item label="报修人">
          <el-input :value="userInfo.name || userInfo.username" disabled />
        </el-form-item>
        
        <el-form-item label="故障描述">
          <el-input 
            type="textarea" 
            v-model="reportFaultForm.faultDescription" 
            rows="4" 
            placeholder="请详细描述设备故障情况" 
            :maxlength="500" 
            show-word-limit 
            resize="none" 
          />
        </el-form-item>
        
        <el-form-item label="报修数量">
          <el-input-number 
            v-model="reportFaultForm.quantity" 
            :min="1" 
            :max="equipment.availableCount" 
            :placeholder="`最大报修数量: ${equipment.availableCount}`"
            style="width: 100%"
          />
        </el-form-item>
      </el-form>
      
      <span slot="footer" class="dialog-footer">
        <el-button @click="reportFaultDialogVisible = false" round>取消</el-button>
        <el-button type="primary" @click="submitReportFaultForm" round>提交报修</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
import Request from '@/utils/request'

export default {
  inject: ['userInfo'],
  props: {
    equipment: {
      type: Object,
      required: true
    }
  },
  data() {
    return {
      detailDialogVisible: false,
      applyDialogVisible: false,
      reportFaultDialogVisible: false,
      applyForm: {
        equipmentId: '',
        userId: '',
        applyDate: '',
        applyPeriod: '',
        quantity: 1,
        reason: '',
      },
      reportFaultForm: {
        equipmentId: '',
        userId: '',
        faultDescription: '',
        quantity: 1
      },
      availablePeriods: [],
      periodQuantities: {},
      maxQuantity: 0,
      datePickerOptions: {
        disabledDate(time) {
          return time.getTime() < Date.now() || time.getTime() > Date.now() + 7 * 24 * 60 * 60 * 1000;
        }
      }
    }
  },
  methods: {
    openApplyDialog() {
      this.applyDialogVisible = true;
      this.applyForm.equipmentId = this.equipment.id;
      this.applyForm.userId = this.userInfo.id;
    },
    fetchAvailablePeriods() {
      if (!this.applyForm.applyDate) return;
      
      this.$message({
        message: '正在加载可用时间段...',
        type: 'info',
        duration: 1000
      });
      
      Request.get('/equipmentApplication/available-periods', {
        params: {
          equipmentId: this.equipment.id,
          applyDate: this.applyForm.applyDate
        }
      }).then(res => {
        if (res.code === '0') {
          const periods = res.data;
          this.availablePeriods = Object.keys(periods).filter(period => periods[period] > 0);
          this.periodQuantities = periods;
          
          if (this.availablePeriods.length === 0) {
            this.$message.warning('当前日期没有可用时间段');
          }
        } else {
          this.$message.error(res.msg || '获取可用时间段失败');
        }
      }).catch(err => {
        this.$message.error('获取可用时间段失败');
        console.error(err);
      });
    },
    resetApplyForm() {
      this.applyForm = {
        equipmentId: '',
        userId: '',
        applyDate: '',
        applyPeriod: '',
        quantity: 1,
        reason: '',
      };
      this.availablePeriods = [];
      this.periodQuantities = {};
      this.maxQuantity = 0;
    },
    resetReportFaultForm() {
      this.reportFaultForm = {
        equipmentId: '',
        userId: '',
        faultDescription: '',
        quantity: 1
      };
    },
    submitApplyForm() {
      if (!this.applyForm.applyDate) {
        this.$message.warning('请选择申请日期');
        return;
      }
      
      if (!this.applyForm.applyPeriod) {
        this.$message.warning('请选择申请时间段');
        return;
      }
      
      if (!this.applyForm.reason) {
        this.$message.warning('请填写申请理由');
        return;
      }
      
      Request.post('/equipmentApplication', this.applyForm)
        .then(res => {
          if (res.code === '0') {
            this.$message.success('申请提交成功');
            this.applyDialogVisible = false;
            this.resetApplyForm();
          } else {
            this.$message.error(res.msg || '申请提交失败');
          }
        })
        .catch(err => {
          this.$message.error('申请提交失败: ' + err);
          console.error(err);
        });
    },
    openReportFaultDialog() {
      Request.get(`/maintenanceRecord/isExistPendingRecord/${this.equipment.id}`)
        .then(res => {
          if (res.code === '0') {
            if (res.data) {
              this.$message.error('该设备已存在报修记录');
            } else {
              this.reportFaultDialogVisible = true;
              this.reportFaultForm.equipmentId = this.equipment.id;
              this.reportFaultForm.userId = this.userInfo.id;
            }
          } else {
            this.$message.error(res.msg || '系统错误');
          }
        })
        .catch(err => {
          this.$message.error('系统错误: ' + err);
          console.error(err);
        });
    },
    submitReportFaultForm() {
      if (!this.reportFaultForm.faultDescription) {
        this.$message.warning('请填写故障描述');
        return;
      }
      
      Request.post('/maintenanceRecord', this.reportFaultForm)
        .then(res => {
          if (res.code === '0') {
            this.$message.success('报修提交成功');
            this.reportFaultDialogVisible = false;
            this.resetReportFaultForm();
          } else {
            this.$message.error(res.msg || '报修提交失败');
          }
        })
        .catch(err => {
          this.$message.error('报修提交失败: ' + err);
          console.error(err);
        });
    }
  },
  watch: {
    'applyForm.applyPeriod': function(newPeriod) {
      if (newPeriod) {
        this.maxQuantity = this.periodQuantities[newPeriod];
      }
    }
  },
  filters: {
    formatStatus(status) {
      const statusMap = {
        'AVAILABLE': '可用',
        'OUT_OF_SERVICE': '停用',
        'UNDER_MAINTENANCE': '维修中'
      };
      return statusMap[status] || '未知';
    },
    periodLabel(period) {
      const map = {
        '08:40-09:40': '8:40～9:40',
        '10:00-11:40': '10:00～11:40',
        '14:00-15:40': '14:00～15:40',
        '16:00-17:40': '16:00～17:40',
        '19:00-20:40': '19:00～20:40',
        'MORNING': '8:40～9:40',
        'AFTERNOON': '14:00～15:40',
        'EVENING': '19:00～20:40'
      };
      return map[period] || period || '';
    }
  }
}
</script>

<style lang="less" scoped>
.equipment-card-wrapper {
  width: 100%;
}

.equipment-card {
  height: 100%;
  border-radius: 12px;
  overflow: hidden;
  transition: all 0.3s ease;
  
  &:hover {
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
  }
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-bottom: 12px;
  border-bottom: 1px solid #EBEEF5;
  margin-bottom: 12px;
}

.equipment-name {
  font-size: 16px;
  font-weight: 600;
  color: #1772B4;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  flex: 1;
}

.status-tag {
  margin-left: 8px;
  flex-shrink: 0;
}

.card-content {
  margin-bottom: 16px;
}

.info-item {
  display: flex;
  margin-bottom: 8px;
  font-size: 14px;
  line-height: 1.5;
  
  &:last-child {
    margin-bottom: 0;
  }
}

.info-label {
  color: #606266;
  width: 100px;
  flex-shrink: 0;
  text-align: right;
  padding-right: 12px;
}

.info-value {
  flex: 1;
  color: #303133;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  
  &.highlight {
    color: #1772B4;
    font-weight: 500;
  }
}

.card-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  border-top: 1px solid #EBEEF5;
  padding-top: 12px;
}

.detail-button {
  padding: 0;
}

.action-buttons {
  display: flex;
  gap: 8px;
}

/* Dialog styles */
.custom-dialog {
  ::v-deep .el-dialog__body {
    padding: 20px;
  }
}

.detail-descriptions {
  margin-bottom: 20px;
}

.application-form {
  .el-form-item {
    margin-bottom: 20px;
  }
}

.available-quantity {
  margin-top: 8px;
}

/* Fix for dialog positioning - remove previous fix and add new one */
::v-deep .el-dialog__wrapper {
  position: fixed;
  top: 0;
  right: 0;
  bottom: 0;
  left: 0;
  overflow: auto;
  margin: 0;
}

::v-deep .el-dialog {
  margin: 0 auto !important;
  position: relative;
  top: 15vh;
  max-width: 90%;
}

/* Responsive styles */
@media (max-width: 768px) {
  .info-label {
    width: 80px;
  }
}
</style>
