<template>
  <div class="page-wrapper">
    <el-card shadow="always">
      <!-- 操作栏 -->
      <div class="control-btns">
        <el-popconfirm title="确认删除?" @confirm="batchDelete">
          <template #reference>
            <el-button v-if="userInfo.role === 'SADMIN'" type="danger" size="medium" style="background-color: red;border-color: red;">批量删除</el-button>
          </template>
        </el-popconfirm>
        <el-button type="primary" size="medium" @click="exportVisible = true"
          style="float:right;margin-right: 10px;background-color: blue;border-color: blue;">导出数据</el-button>
      </div>
      <!-- 查询栏 -->
      <el-form ref="searchForm" :inline="true" :model="listQuery" label-width="90px" class="search-form">
        <el-form-item label="实验室名称">
          <el-select v-model="listQuery.labId" placeholder="请选择实验室" filterable>
            <el-option v-for="lab in labList" :key="lab.id" :label="lab.name" :value="lab.id" />
          </el-select>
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
        <el-table-column prop="user.name" label="申请人" />
        <el-table-column prop="applyDate" label="申请日期" width="120" />
        <el-table-column prop="applyPeriod" label="申请时间段" width="120">
          <template slot-scope="scope">
            <span>{{ scope.row.applyPeriod|periodFilter(false) }}</span>
          </template>
        </el-table-column>
        <el-table-column prop="labId" label="实验室ID" />
        <el-table-column prop="lab.name" label="实验室名称" width="140" show-overflow-tooltip />
        <el-table-column prop="status" label="申请状态" width="120">
          <template slot-scope="scope">
            <el-tag size="small" :type="scope.row.status|statusColor">{{ scope.row.status|statusFilter}}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="createdAt" label="创建时间" width="200">
          <template slot-scope="scope">
            <span>{{ scope.row.createdAt|formatDate }}</span>
          </template>
        </el-table-column>
        <el-table-column prop="updatedAt" label="更新时间" width="200">
          <template slot-scope="scope">
            <span>{{ scope.row.updatedAt|formatDate }}</span>
          </template>
        </el-table-column>
        <el-table-column v-if="userInfo.role !== 'EXPERIMENTER'" label="审批" width="150" fixed="left">
          <template slot-scope="scope">
            <el-switch v-if="showApprovalButton(scope.row)" :value="scope.row.status" active-text="同意" inactive-text="拒绝" :active-value="'APPROVED'"
              :inactive-value="'REJECTED'" @change="(val) => handleSave(scope.row, val==='APPROVED' ? 'APPROVED' : 'REJECTED')">
            </el-switch>
            <el-tag v-if="scope.row.isShowTimeOutTag" size="small" type="info" >时间已过</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="200" fixed="right">
          <template slot-scope="scope">
            <el-button v-if="userInfo.role === 'SADMIN'" size="mini" type="danger" @click="handleDelete(scope.$index, scope.row)">删除</el-button>
            <el-button v-if="showCancelButton(scope.row)" size="mini" type="warning" @click="handleSave(scope.row, 'CANCEL')">取消申请</el-button>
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
    </el-card>
  </div>
</template>
<script>
import excel from '../utils/excel.js'
import Pagination from '../components/Pagination/index.vue'
import Request from '../utils/request.js'

export default {
  name: 'labApplicationManager',
  components: { Pagination },
  inject: ['userInfo'],
  data() {
    return {
      urlPrefix: '/labApplication',// URL 前缀
      pageTitle: '实验室申请表',
      listLoading: true,
      listQuery: {
        currentPage: 1,
        pageSize: 10,
        labId: '',
        userId: '',
      },
      dialogForm: {
        id: '',
        userId: '',
        applyDate: '',
        user: {
          id: '',
          name: '',

        },
        applyPeriod: '',
        labId: '',
        lab: {
          id: '',
          name: '',
        },
        status: '',
        createdAt: '',
        updatedAt: '',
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
      labList: [],
    }
  },
  created() {
    this.loadLabList()
    this.fetchData()
  },
  methods: {
    loadLabList() {
      Request.get('/laboratory').then(res => {
        if (res.code === '0' && Array.isArray(res.data)) {
          this.labList = res.data
        }
      })
    },
    handleSelectionChange(val) {
      this.multipleSelection = val.map(v => v.id)
    },
    openDialog(row = {}) {
      this.dialogForm = { ...row }
      this.formVisible = true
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
        this.listQuery.userId = this.userInfo.id
      }else{
        this.listQuery.userId = ''
      }
      this.listLoading = true
      Request.get(`${this.urlPrefix}/page`, {
        params: {
          currentPage: this.listQuery.currentPage,
          size: this.listQuery.pageSize,
          labId: this.listQuery.labId,
          userId: this.listQuery.userId,
        }
      }).then(response => {
        const data = response.data;
        if (response.code === '0') {
          this.total = data.total
          this.tableData = data.records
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
      this.fetchData()
    },
    handleSave(row, status) {
      const url = `${this.urlPrefix}/${row.id}`;
      Request.put(url, { ...row, status }).then(response => {
        if (response.code == 0) {
          this.$message({
            type: 'success',
            message: `申请已${status === 'APPROVED' ? '同意' : status === 'REJECTED' ? '拒绝' : '取消'}!`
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
          header: ['id', '申请人ID', '申请日期', '申请时间段', '实验室ID', '申请状态', '创建时间', '更新时间'],
          key: ['id', 'userId', 'applyDate', 'applyPeriod', 'labId', 'status', 'createdAt', 'updatedAt'],
          data: this.tableData,
          autoWidth: true,
          fileName: '实验室申请表数据表',
          bookType: type
        };
        excel.exportDataToExcel(params);
        this.exportVisible = false;
      }
    },
    showCancelButton(row) {
      if (this.userInfo.role !== 'EXPERIMENTER') {
        return false;
      }
      if (row.status === 'APPROVED' || row.status === 'CANCEL') {
        return false;
      }
      const currentTime = new Date();
      const applyDate = new Date(row.applyDate);
      const applyPeriod = row.applyPeriod;

      if (currentTime.toDateString() !== applyDate.toDateString()) {
        return true;
      }

      const periodStartTime = this.getPeriodStartTime(applyPeriod, applyDate);
      if (periodStartTime && currentTime >= periodStartTime) {
        return false;
      }

      return true;
    },
    showApprovalButton(row) {
      const currentTime = new Date();
      const applyDate = new Date(row.applyDate);
      const applyPeriod = row.applyPeriod;
      if (row.status === 'CANCEL') {
        return false;
      }
      if (currentTime < applyDate) {

        return true;
      }

      const periodStartTime = this.getPeriodStartTime(applyPeriod, applyDate);
      if (periodStartTime && currentTime >= periodStartTime) {
          row.isShowTimeOutTag = true;
        return false;
      }

      return true;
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
    }
  },
  computed: {
    datePickerOptions() {
      return {
        disabledDate(time) {
          return time.getTime() < Date.now() - 86400000; // Disable dates before today
        }
      };
    }
  },
  filters: {
    statusFilter(status) {
      const map = {
        'PENDING': '待审核',
        'APPROVED': '已同意',
        'REJECTED': '已拒绝',
        'CANCEL': '已取消申请',
        'TIME_PASSED': '时间已过'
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
        'TIME_PASSED': 'warning'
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