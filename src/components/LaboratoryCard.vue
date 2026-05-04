<template>
  <div class="laboratory-card-wrapper">
    <el-card class="laboratory-card" shadow="hover">
      <div class="card-header">
        <div class="laboratory-name">{{ lab.name }}</div>
        <el-tag
          size="small"
          :type="lab.status | tagColor"
          effect="plain"
          class="status-tag"
        >
          {{ lab.status | formatStatus }}
        </el-tag>
      </div>
      
      <div class="card-content">
        <div class="info-item">
          <div class="info-label">所属学院</div>
          <div class="info-value">{{ lab.faculty ? lab.faculty.name : '未设置' }}</div>
        </div>
        
        <div class="info-item">
          <div class="info-label">位置</div>
          <div class="info-value">{{ lab.location }}</div>
        </div>
        
        <div class="info-item">
          <div class="info-label">负责人</div>
          <div class="info-value">{{ lab.admin ? lab.admin.name : '未设置' }}</div>
        </div>
      </div>
      
      <div class="card-footer">
        <el-button 
          type="primary" 
          size="small" 
          icon="el-icon-view" 
          @click="detailDialogVisible = true"
          class="detail-button"
          plain
          round
        >
          详细信息
        </el-button>
        
        <div class="action-buttons">
          <el-button 
            type="primary" 
            size="small" 
            icon="el-icon-date" 
            @click="openApplyDialog"
            :disabled="lab.status === 'OUT_OF_SERVICE'"
            plain
            round
          >
            申请
          </el-button>
        </div>
      </div>
    </el-card>
    
    <!-- 详细信息对话框 -->
    <el-dialog 
      :visible.sync="detailDialogVisible" 
      title="实验室详情" 
      width="65%" 
      @close="detailDialogVisible = false"
      class="custom-dialog"
      append-to-body
    >
      <div class="detail-descriptions">
        <div class="detail-grid">
          <div class="detail-item">
            <span class="detail-label">实验室名称</span>
            <span class="detail-value">{{ lab.name }}</span>
          </div>
          <div class="detail-item">
            <span class="detail-label">所属学院</span>
            <span class="detail-value">{{ lab.faculty ? lab.faculty.name : '未设置' }}</span>
          </div>
          <div class="detail-item">
            <span class="detail-label">实验室位置</span>
            <span class="detail-value">{{ lab.location }}</span>
          </div>
          <div class="detail-item">
            <span class="detail-label">实验室面积</span>
            <span class="detail-value">{{ lab.area }} 平方米</span>
          </div>
          <div class="detail-item">
            <span class="detail-label">实验室人数</span>
            <span class="detail-value">{{ lab.peopleCount || 0 }} 人</span>
          </div>
          <div class="detail-item">
            <span class="detail-label">实验室状态</span>
            <span class="detail-value">{{ lab.status | formatStatus }}</span>
          </div>
          <div class="detail-item">
            <span class="detail-label">负责人</span>
            <span class="detail-value">{{ lab.admin ? lab.admin.name : '未设置' }}</span>
          </div>
          <div class="detail-item">
            <span class="detail-label">联系方式</span>
            <span class="detail-value">{{ lab.contactInfo }}</span>
          </div>
        </div>

        <div class="detail-block">
          <div class="detail-block-title">实验室图片</div>
          <div v-if="lab.imageUrl" class="lab-detail-image-box">
            <el-image
              class="lab-detail-image"
              :src="formatImageUrl(lab.imageUrl)"
              fit="contain"
              :preview-src-list="[formatImageUrl(lab.imageUrl)]"
            />
          </div>
          <el-empty v-else description="暂无实验室图片" :image-size="90" />
        </div>

        <div class="detail-block">
          <div class="detail-block-title">详细描述</div>
          <div class="detail-text">{{ lab.description || '暂无描述' }}</div>
        </div>

        <div class="detail-block">
          <div class="detail-block-title">规章制度</div>
          <div class="detail-text">{{ lab.regulation || '暂无规章制度' }}</div>
        </div>
      </div>
      
      <span slot="footer" class="dialog-footer">
        <el-button type="primary" @click="detailDialogVisible = false" round>关闭</el-button>
      </span>
    </el-dialog>

    <!-- 申请实验室对话框 -->
    <el-dialog 
      title="申请实验室" 
      :visible.sync="applyDialogVisible" 
      width="60%" 
      class="custom-dialog"
      @close="resetApplyForm"
      append-to-body
    >
      <el-form :model="applyForm" label-width="120px" class="application-form">
        <el-form-item label="实验室名称">
          <el-input v-model="lab.name" disabled />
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
        </el-form-item>
      </el-form>

      <div class="equipment-list-section">
        <div class="equipment-list-title">实验室设备列表</div>
        <el-table
          v-loading="equipmentListLoading"
          :data="equipmentList"
          size="small"
          border
          class="equipment-list-table"
        >
          <el-table-column prop="nameModel" label="设备名称" min-width="180" show-overflow-tooltip />
          <el-table-column prop="category.name" label="设备分类" min-width="120" show-overflow-tooltip />
          <el-table-column prop="manufacturer" label="制造商" min-width="120" show-overflow-tooltip />
          <el-table-column prop="availableCount" label="可用数量" width="100" />
        </el-table>
        <div class="equipment-pagination">
          <el-pagination
            background
            layout="total, prev, pager, next"
            :current-page.sync="equipmentQuery.currentPage"
            :page-size="equipmentQuery.pageSize"
            :total="equipmentTotal"
            @current-change="fetchEquipmentList"
          />
        </div>
      </div>
      
      <span slot="footer" class="dialog-footer">
        <el-button @click="applyDialogVisible = false" round>取消</el-button>
        <el-button type="primary" @click="submitApplication" round>提交申请</el-button>
      </span>
    </el-dialog>
  </div>
</template>

<script>
import Request from '@/utils/request';

export default {
  name: 'LaboratoryCard',
  inject: ['userInfo'],
  props: {
    lab: {
      type: Object,
      required: true
    }
  },
  data() {
    return {
      detailDialogVisible: false,
      applyDialogVisible: false,
      applyForm: {
        labId: '',
        userId: '',
        applyDate: '',
        applyPeriod: ''
      },
      equipmentList: [],
      equipmentTotal: 0,
      equipmentListLoading: false,
      equipmentQuery: {
        currentPage: 1,
        pageSize: 5
      },
      availablePeriods: [],
      datePickerOptions: {
        disabledDate(time) {
          return time.getTime() < Date.now() || time.getTime() > Date.now() + 7 * 24 * 60 * 60 * 1000;
        }
      }
    };
  },
  methods: {
    formatImageUrl(url) {
      if (!url) return ''
      if (/^https?:\/\//i.test(url) || url.startsWith('/api/')) {
        return url
      }
      return `/api${url.startsWith('/') ? url : `/${url}`}`
    },
    submitApplication() {
      if (!this.applyForm.applyDate) {
        this.$message.warning('请选择申请日期');
        return;
      }
      
      if (!this.applyForm.applyPeriod) {
        this.$message.warning('请选择申请时间段');
        return;
      }
      
      Request.post('/labApplication', this.applyForm)
        .then(res => {
          if (res.code === '0') {
            this.$message({
              type: 'success',
              message: '申请成功'
            });
            this.applyDialogVisible = false;
            this.resetApplyForm();
          } else {
            this.$message({
              type: 'error',
              message: res.msg || '申请失败'
            });
          }
        })
        .catch(err => {
          this.$message({
            type: 'error',
            message: '申请失败: ' + err
          });
          console.error(err);
        });
    },
    resetApplyForm() {
      this.applyForm = {
        labId: '',
        userId: '',
        applyDate: '',
        applyPeriod: ''
      };
      this.availablePeriods = [];
      this.equipmentList = [];
      this.equipmentTotal = 0;
      this.equipmentQuery.currentPage = 1;
      this.equipmentQuery.pageSize = 5;
    },
    fetchEquipmentList(page = this.equipmentQuery.currentPage) {
      this.equipmentQuery.currentPage = page
      this.equipmentListLoading = true
      Request.get('/equipment/page', {
        params: {
          labId: this.lab.id,
          currentPage: this.equipmentQuery.currentPage,
          size: this.equipmentQuery.pageSize
        }
      }).then(res => {
        if (res.code === '0') {
          this.equipmentList = res.data.records || []
          this.equipmentTotal = res.data.total || 0
        } else {
          this.$message.error(res.msg || '获取设备列表失败')
        }
      }).catch(err => {
        this.$message.error('获取设备列表失败')
        console.error(err)
      }).finally(() => {
        this.equipmentListLoading = false
      })
    },
    fetchAvailablePeriods() {
      if (!this.applyForm.applyDate) return;
      
      this.$message({
        message: '正在加载可用时间段...',
        type: 'info',
        duration: 1000
      });
      
      Request.get('/labApplication/available-periods', {
        params: {
          labId: this.applyForm.labId,
          applyDate: this.applyForm.applyDate
        }
      }).then(response => {
        if (response.code === '0') {
          this.availablePeriods = response.data;
          
          if (this.availablePeriods.length === 0) {
            this.$message.warning('当前日期没有可用时间段');
          }
        } else {
          this.$message({
            type: 'error',
            message: response.msg || '获取可用时间段失败'
          });
        }
      }).catch(err => {
        this.$message({
          type: 'error',
          message: '获取可用时间段失败'
        });
        console.error(err);
      });
    },
    openApplyDialog() {
      this.applyForm.labId = this.lab.id;
      this.applyForm.userId = this.userInfo.id;
      this.applyDialogVisible = true;
      this.fetchEquipmentList(1);
    }
  },
  filters: {
    formatStatus(status) {
      const statusMap = {
        AVAILABLE: '正常使用',
        OUT_OF_SERVICE: '停用'
      };
      return statusMap[status] || '未知';
    },
    tagColor(status) {
      const statusMap = {
        AVAILABLE: 'success',
        OUT_OF_SERVICE: 'danger'
      };
      return statusMap[status] || 'info';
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
};
</script>

<style lang="less" scoped>
.laboratory-card-wrapper {
  width: 100%;
}

.laboratory-card {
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

.laboratory-name {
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
  width: 80px;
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
}

.card-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  border-top: 1px solid #EBEEF5;
  padding-top: 12px;
}

.detail-button {
  font-weight: 500;
  border-color: #1772B4;
  color: #1772B4;

  &:hover {
    background-color: #1772B4;
    border-color: #1772B4;
    color: #fff;
  }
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

.detail-grid {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  margin-bottom: 16px;
}

.detail-item {
  width: 49%;
  margin-bottom: 10px;
  padding: 10px 12px;
  border: 1px solid #ebeef5;
  border-radius: 6px;
  background: #fff;
  box-sizing: border-box;
}

.detail-label {
  display: inline-block;
  min-width: 78px;
  color: #909399;
  margin-right: 8px;
}

.detail-value {
  color: #303133;
  word-break: break-word;
}

.detail-block {
  border: 1px solid #ebeef5;
  border-radius: 6px;
  background: #fff;
  margin-bottom: 12px;
  padding: 12px;
}

.detail-block-title {
  font-weight: 600;
  color: #303133;
  margin-bottom: 10px;
}

.detail-text {
  color: #606266;
  line-height: 1.7;
  white-space: pre-wrap;
}

.lab-detail-image-box {
  width: 100%;
  max-width: 320px;
  height: 320px;
  margin: 0 auto;
  border: 1px solid #ebeef5;
  border-radius: 6px;
  background: #fafafa;
  display: flex;
  align-items: center;
  justify-content: center;
}

.lab-detail-image {
  width: 100%;
  height: 100%;
}

.application-form {
  .el-form-item {
    margin-bottom: 20px;
  }
}

.equipment-list-section {
  margin-top: 16px;
  padding-top: 12px;
  border-top: 1px solid #ebeef5;
}

.equipment-list-title {
  font-size: 14px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 10px;
}

.equipment-list-table {
  margin-bottom: 12px;
}

.equipment-pagination {
  display: flex;
  justify-content: flex-end;
}

/* Fix for dialog positioning */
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
    width: 70px;
  }

  .detail-item {
    width: 100%;
  }
}
</style>
