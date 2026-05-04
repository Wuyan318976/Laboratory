<template>
  <div class="page-wrapper">
    <el-card shadow="always">
      <!-- 操作栏 -->
      <div class="control-btns">
        <el-popconfirm title="确认删除?" @confirm="batchDelete">
          <template #reference>
            <el-button v-if="userInfo.role === 'SADMIN'" type="danger" size="medium">批量删除</el-button>
          </template>
        </el-popconfirm>
        <el-button type="primary" size="medium" @click="exportVisible = true"
          style="float:right;margin-right: 10px;">导出数据</el-button>
      </div>
      <!-- 查询栏 -->
      <el-form ref="searchForm" :inline="true" :model="listQuery" label-width="90px" class="search-form">
        <!-- <el-form-item label="申请人">
          <el-input v-model="listQuery.userId" placeholder="请输入申请人" />
        </el-form-item> -->
        <el-form-item label="申请状态">
          <el-select v-model="listQuery.status" placeholder="请选择申请状态">
            <el-option label="申请待审核" value="PENDING" />
            <el-option label="申请已同意" value="APPROVED" />
            <el-option label="申请已拒绝" value="REJECTED" />
            <el-option label="已取消申请" value="CANCEL" />
            <el-option label="归还待审核" value="RETURN_PENDING" />
            <el-option label="归还成功" value="RETURN_OK" />
            <el-option label="归还不通过" value="RETURN_FAILED" />
          </el-select>
        </el-form-item>
        <!-- 设备 -->
        <el-form-item label="设备名称">
          <el-input v-model="listQuery.equipmentNameModel" placeholder="请输入设备名称" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" size="medium" style="background-color: blue;border-color: blue;" @click="onSubmit">查询</el-button>
        </el-form-item>
        <el-form-item>
          <el-button type="danger" size="medium" style="background-color: red;border-color: red;" @click="onReset">重置</el-button>
        </el-form-item>
      </el-form>
      <el-table ref="multipleTable" v-loading="listLoading" :data="tableData" @selection-change="handleSelectionChange">
        <el-table-column type="selection" width="60" />
        <el-table-column prop="id" label="id" />
        <el-table-column v-if="userInfo.role !== 'EXPERIMENTER'" prop="userId" label="申请人ID" />
        <el-table-column v-if="userInfo.role !== 'EXPERIMENTER'" prop="user.name" label="申请人姓名" />
        <el-table-column prop="applyDate" label="申请日期" width="120">
          <template slot-scope="scope">
            {{ scope.row.applyDate|formatDate(false) }}
          </template>
        </el-table-column>
        <el-table-column prop="applyPeriod" label="申请时间段" width="120">
          <template slot-scope="scope">
            {{ scope.row.applyPeriod|periodFilter }}
          </template>
        </el-table-column>
        <el-table-column prop="equipmentId" label="申请实验器材id" width="120" />
        <el-table-column prop="equipment.nameModel" label="实验器材名称" width="120" />
        <el-table-column prop="quantity" label="申请数量" />
        <el-table-column prop="status" label="申请状态" width="120">
          <template slot-scope="scope">
            <el-tag size="small" :type="scope.row.status|statusColor">{{ scope.row.status|statusFilter}}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="createdAt" label="创建时间" width="180">
          <template slot-scope="scope">
            {{ scope.row.createdAt|formatDate }}
          </template>
        </el-table-column>
        <el-table-column prop="updatedAt" label="更新时间" width="180">
          <template slot-scope="scope">
            {{ scope.row.updatedAt|formatDate }}
          </template>
        </el-table-column>
        <el-table-column prop="reason" label="申请理由" width="240" show-overflow-tooltip />

        <el-table-column v-if="userInfo.role !== 'EXPERIMENTER'" label="审批" width="230" fixed="left">
          <template slot-scope="scope">
            <el-switch v-if="showApprovalSwitch(scope.row)" :value="scope.row.status" :active-text="getActiveText(scope.row.status)"
              :inactive-text="getInactiveText(scope.row.status)" :active-value="getActiveValue(scope.row.status)"
              :inactive-value="getInactiveValue(scope.row.status)" @change="(val) => handleSave(scope.row, val)">
            </el-switch>
            <el-tag v-if="scope.row.isShowTimeOutTag&&scope.row.status!=='RETURN_PENDING'&&scope.row.status!=='RETURN_OK'&&scope.row.status!=='RETURN_FAILED'" size="small" type="info" >时间已过</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="200" fixed="right">
          <template slot-scope="scope">
            <el-button v-if="userInfo.role === 'SADMIN'" size="mini" type="danger" @click="handleDelete(scope.$index, scope.row)">删除</el-button>
            <el-button v-if="showCancelButton(scope.row)" size="mini" type="warning" @click="handleSave(scope.row, 'CANCEL')">取消申请</el-button>
            <el-button v-if="showReturnButton(scope.row)" size="mini" type="success" @click="handleSave(scope.row, 'RETURN_PENDING')">归还</el-button>
            <el-button v-if="scope.row.status === 'RETURN_OK'&&userInfo.role === 'EXPERIMENTER'" size="mini" type="primary" @click="openFeedbackDialog(scope.row)">使用反馈</el-button>
          </template>
        </el-table-column>
      </el-table>
      <!-- 分页栏 -->
      <Pagination :total="total" :page.sync="listQuery.currentPage" :limit.sync="listQuery.pageSize" @pagination="fetchData" />
      <!-- 导出数据 弹出栏 -->
      <el-dialog title="导出数据" :visible.sync="exportVisible" width="30%">
        <div class="export-data" style="display: flex;flex-direction: row;justify-content: space-between;">
          <el-button type="primary" @click="exportTable('xlsx')">EXCEL格式</el-button>
          <el-button type="primary" @click="exportTable('csv')">CSV格式</el-button>
          <el-button type="primary" @click="exportTable('txt')">TXT格式</el-button>
        </div>
        <div class="hints">TIP：请选择要导出数据的格式。</div>
      </el-dialog>
      <el-dialog title="使用反馈" :visible.sync="feedbackVisible" width="40%">
        <el-form :model="feedbackForm">
          <el-form-item label="用户ID">
            <el-input v-model="feedbackForm.userId" disabled></el-input>
          </el-form-item>
          <el-form-item label="设备ID">
            <el-input v-model="feedbackForm.equipmentId" disabled></el-input>
          </el-form-item>
          <el-form-item label="联系方式">
            <el-input v-model="feedbackForm.contactInfo"></el-input>
          </el-form-item>
          <el-form-item label="反馈内容">
            <el-input type="textarea" v-model="feedbackForm.feedbackContent" rows="4" resize="none"></el-input>
          </el-form-item>
        </el-form>
        <div slot="footer" class="dialog-footer">
          <el-button @click="feedbackVisible = false">取消</el-button>
          <el-button type="primary" @click="submitFeedback">保存</el-button>
        </div>
      </el-dialog>
    </el-card>
  </div>
</template>
<script>
import excel from '../utils/excel.js'
import Pagination from '../components/Pagination/index.vue'
import Request from '../utils/request.js'

export default {
  name: 'equipmentApplicationManager',
  components: { Pagination },
  inject: ['userInfo'],
  data() {
    return {
      urlPrefix: '/equipmentApplication',// URL 前缀
      pageTitle: '设备申请管理',
      listLoading: true,
      listQuery: {
        currentPage: 1,
        pageSize: 10,
        userId: '',
        status: '',
        equipmentNameModel: ''
      },
      dialogForm: {
        id: '',
        userId: '',
        equipmentApplicationId: '',
        applyDate: '',
        applyPeriod: '',
        equipmentId: '',
        quantity: '',
        status: '',
        createdAt: '',
        updatedAt: '',
        reason: '',
      },
      total: 0,
      tableData: [],
      multipleSelection: [],
      formVisible: false,
      formRules: {
        // Add form validation rules here
      },
      isSubmit: false,
      exportVisible: false,
      feedbackVisible: false,
      feedbackForm: {
        userId: '',
        equipmentId: '',
        contactInfo: '',
        feedbackContent: '',
        feedbackTime: ''
      }
    }
  },
  created() {
    this.fetchData()
  },
  methods: {
    handleSelectionChange(val) {
      this.multipleSelection = val.map(v => v.id)
    },
    handleDelete(index, row) {
      this.$confirm('此操作将删除选中数据, 是否继续?', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }).then(() => {
        Request.delete(this.urlPrefix + '/' + + row.id).then(response => {
          if (response.code == 0) {
            this.$message({
              type: 'success',
              message: '删除成功!'
            })
            this.onReset()
          } else {
            this.$message({
              type: 'error',
              message: response.msg
            })
          }
        });
      }).catch(() => {
        this.$message({
          type: 'info',
          message: '已取消删除'
        })
      })
    },
    batchDelete() {
      if (this.multipleSelection.length < 1) {
        this.$message({
          message: '请先选择要删除的数据！',
          type: 'warning'
        })
      } else {
        Request.delete(`${this.urlPrefix}/batch?ids=${this.multipleSelection.join(',')}`).then(res => {
          if (res.code === '0') {
            this.$message({
              showClose: true,
              message: '批量删除成功',
              type: 'success'
            });
            this.onReset()
          } else {
            this.$message({
              showClose: true,
              message: res.msg,
              type: 'error',
            });
          }
        })
      }
    },
    fetchData() {
        if(this.userInfo.role === 'EXPERIMENTER'){
            this.listQuery.userId = this.userInfo.id;
        }else{
            this.listQuery.userId = '';
        }
      this.listLoading = true
      Request.get(`${this.urlPrefix}/page`, {
        params: {
          currentPage: this.listQuery.currentPage,
          size: this.listQuery.pageSize,
          status: this.listQuery.status,
          equipmentNameModel: this.listQuery.equipmentNameModel,
          userId: this.listQuery.userId
        }
      }).then(response => {
        const data = response.data;
        if (response.code === '0') {
          this.total = data.total
        //   不为空才转换
        if(data.total > 0){
          this.tableData = data.records.map(record => ({
            ...record,
            isShowTimeOutTag: false
          }))
        }else{
          this.tableData = [];
        }
        }
      })
      this.listLoading = false
    },
    onSubmit() {
      this.listQuery.currentPage = 1
      this.fetchData()
    },
    onReset() {
      this.listQuery.currentPage = 1
      this.listQuery.pageSize = 10;
      this.listQuery.status = '';
      this.listQuery.equipmentNameModel = '';
      this.listQuery.userId = '';
      this.fetchData()
    },
    handleSave(row, status) {
      const url = `${this.urlPrefix}/${row.id}`;
      Request.put(url, { ...row, status }).then(response => {
        if (response.code == 0) {
          this.$message({
            type: 'success',
            message: "操作成功!"
          });
          this.fetchData();
        } else {
          this.$message({
            type: 'error',
            message: response.msg
          });
        }
      });
    },
    exportTable(type) {
      if (this.tableData.length) {
        const params = {
          header: ['id', '申请人ID', '申请日期', '申请时间段', '申请实验器材id', '申请数量', '申请状态', '创建时间', '更新时间', '申请理由'],
          key: ['id', 'userId', 'applyDate', 'applyPeriod', 'equipmentId', 'quantity', 'status', 'createdAt', 'updatedAt', 'reason'],
          data: this.tableData,
          autoWidth: true,
          fileName: '设备申请管理数据表',
          bookType: type
        };
        excel.exportDataToExcel(params);
        this.exportVisible = false;
      }
    },
    showCancelButton(row) {
        if(this.userInfo.role !== 'EXPERIMENTER'){
            return false;
        }
      if (row.status === 'APPROVED' || row.status === 'CANCEL') {
        return false;
      }
      const currentTime = new Date();
      const applyDate = new Date(row.applyDate);
      const applyPeriod = row.applyPeriod;
      if (currentTime < applyDate) {
        return true;
      }

      const periodStartTime = this.getPeriodStartTime(applyPeriod, applyDate);
      if (periodStartTime && currentTime >= periodStartTime) {
        return false;
      }

      return true;
    },
    showApprovalSwitch(row) {
      const currentTime = new Date();
      const applyDate = new Date(row.applyDate);
      const applyPeriod = row.applyPeriod;
      if (row.status === 'CANCEL') {
        return false;
      }
      if(row.status === 'RETURN_PENDING'||row.status === 'RETURN_OK'||row.status === 'RETURN_FAILED'){
        return true;
      }
      if (currentTime< applyDate) {
 
        return true;
      }
      console.log(currentTime)

      const periodStartTime = this.getPeriodStartTime(applyPeriod, applyDate);
      if (periodStartTime && currentTime >= periodStartTime) {
        row.isShowTimeOutTag = true;
        return false;
      }

      return true;

    },
    getActiveText(status) {
      return ['RETURN_PENDING', 'RETURN_OK', 'RETURN_FAILED'].includes(status) ? '归还通过' : '申请同意';
    },
    getInactiveText(status) {
      return ['RETURN_PENDING', 'RETURN_OK', 'RETURN_FAILED'].includes(status) ? '归还不通过' : '申请拒绝';
    },
    getActiveValue(status) {
      return ['RETURN_PENDING', 'RETURN_OK', 'RETURN_FAILED'].includes(status) ? 'RETURN_OK' : 'APPROVED';
    },
    getInactiveValue(status) {
      return ['RETURN_PENDING', 'RETURN_OK', 'RETURN_FAILED'].includes(status) ? 'RETURN_FAILED' : 'REJECTED';
    },
    showReturnButton(row) {
        if(this.userInfo.role !== 'EXPERIMENTER'){
            return false;
        }
      if (row.status !== 'APPROVED') {
        return false;
      }
      const currentTime = new Date();
      const applyDate = new Date(row.applyDate);
      const applyPeriod = row.applyPeriod;

      if (currentTime < applyDate) {
        return false;
      }

      const periodStartTime = this.getPeriodStartTime(applyPeriod, applyDate);
      if (periodStartTime && currentTime >= periodStartTime) {
        return true;
      }

      return false;
    },
    getPeriodStartTime(period, applyDate) {
      const startTimeMap = {
        '08:40-09:40': '08:40',
        '10:00-11:40': '10:00',
        '14:00-15:40': '14:00',
        '16:00-17:40': '16:00',
        '19:00-20:40': '19:00',
        'MORNING': '08:40',
        'AFTERNOON': '14:00',
        'EVENING': '19:00'
      }
      const startTime = startTimeMap[period]
      if (!startTime) {
        return null
      }
      const [hours, minutes] = startTime.split(':').map(Number)
      const date = new Date(applyDate)
      date.setHours(hours, minutes, 0, 0)
      return date
    },
    openFeedbackDialog(row) {
        Request.get(`/equipmentFeedback/isExistRecordByEquipmentApplicationId/${row.id}`).then(res => {
            if(res.code === '0'){
                this.$message.error('您已提交过反馈，请勿重复提交');
                return;
            }
            this.feedbackForm.userId = row.userId;
            this.feedbackForm.equipmentId = row.equipmentId;
            this.feedbackForm.contactInfo = row.user.phone; // Assuming userInfo is available
            this.feedbackVisible = true;
        });
    },
    submitFeedback() {
      this.feedbackForm.feedbackTime = new Date().toISOString();
      Request.post('/equipmentFeedback', this.feedbackForm ).then(response => {
        if (response.code === '0') {
          this.$message({
            type: 'success',
            message: '反馈提交成功!'
          });
          this.feedbackVisible = false;
        } else {
          this.$message({
            type: 'error',
            message: response.msg
          });
        }
      });
    }
  },
  filters: {
    statusFilter(status) {
      const map = {
        'PENDING': '申请待审核',
        'APPROVED': '申请已同意',
        'REJECTED': '申请已拒绝',
        'CANCEL': '已取消申请',
        'RETURN_PENDING': '归还待审核',
        'TIME_PASSED': '时间已过',
        'RETURN_OK': '归还成功',
        'RETURN_FAILED': '归还不通过'
      }
      return map[status] || '';
    },
    periodFilter(period) {
      const map = {
        '08:40-09:40': '8:40～9:40',
        '10:00-11:40': '10:00～11:40',
        '14:00-15:40': '14:00～15:40',
        '16:00-17:40': '16:00～17:40',
        '19:00-20:40': '19:00～20:40',
        'MORNING': '8:40～9:40',
        'AFTERNOON': '14:00～15:40',
        'EVENING': '19:00～20:40'
      }
      return map[period] || period || '';
    },
    statusColor(status) {
      const map = {
        'PENDING': 'primary',
        'APPROVED': 'success',
        'REJECTED': 'danger',
        'CANCEL': 'info',
        'TIME_PASSED': 'warning',
        'RETURN_PENDING': 'primary',
        'RETURN_OK': 'success',
        'RETURN_FAILED': 'danger'
      }
      return map[status] || '';
    },
   
  }
}
</script>
<style lang="less">
.page-wrapper {
  .el-card {
    min-height: 656px;
  }
  .control-btns {
    text-align: left;
    margin-bottom: 20px;
  }
  .search-form {
    text-align: left;
    margin-bottom: 15px;
    background-color: #f7f8fb;
    height: auto !important;
    width: auto !important;
  }
  .search-form .el-form-item {
    margin-bottom: 0px !important;
  }
  .el-table thead {
    font-weight: 600;
    th {
      background-color: #f2f3f7;
    }
  }
  .dialog-form {
    .el-input {
      width: 90%;
    }
    .footer-item {
      margin-top: 50px;
      text-align: right;
    }
  }
  .export-data {
    width: 300px;
    margin: 0 auto 30px;
  }
  .hints {
    font-size: 12px;
    color: #aaa;
    text-align: center;
  }
}
</style>