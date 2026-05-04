<template>
  <div class="page-wrapper">
    <el-card shadow="always">
      <!-- 操作栏 -->
      <div class="control-btns">
        <el-popconfirm  title="确认删除?" @confirm="batchDelete">
          <template #reference>
            <el-button v-if="userInfo.role === 'SADMIN'" type="danger" size="medium" style="background-color: red;border-color: red;">批量删除</el-button>
          </template>
        </el-popconfirm>
        <el-button type="primary" size="medium" @click="exportVisible = true"
          style="float:right;margin-right: 10px;background-color: blue;border-color: blue;">导出数据</el-button>
      </div>
      <!-- 查询栏 -->
      <el-form ref="searchForm" :inline="true" :model="listQuery" label-width="90px" class="search-form">
        <el-form-item label="设备名称">
           <el-input v-model="listQuery.equipmentNameModel" placeholder="请输入设备名称" />
        </el-form-item>

        <!-- 维修状态 -->
        <el-form-item label="维修状态">
          <el-select v-model="listQuery.maintenanceStatus" placeholder="请选择">
            <el-option label="待维修" value="PENDING"></el-option>
            <el-option label="维修成功" value="SUCCESS"></el-option>
            <el-option label="部分维修失败" value="PARTIAL_FAILED"></el-option>
            <el-option label="全部维修失败" value="ALL_FAILED"></el-option>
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
        <el-table-column prop="equipmentId" label="设备id" />
        <el-table-column prop="equipment.nameModel" label="设备名称" width="150" show-overflow-tooltip />
        <el-table-column v-if="userInfo.role !== 'EXPERIMENTER'" prop="userId" label="上报人id" />
        <el-table-column v-if="userInfo.role !== 'EXPERIMENTER'" prop="user.name" label="上报人姓名" width="100" show-overflow-tooltip />
        <el-table-column prop="faultDescription" label="故障描述" />
        <el-table-column prop="maintenanceStatus" label="维修状态" width="120">
            <!-- <template slot-scope="scope">{{scope.row.maintenanceStatus|formatMaintenanceStatus}}</template> -->
            <template slot-scope="scope">
              <el-tag size="small" :type="scope.row.maintenanceStatus|statusColor">{{scope.row.maintenanceStatus|formatMaintenanceStatus}}</el-tag>
            </template>
        </el-table-column>
        <el-table-column prop="maintenanceCost" label="维修费用" />
        <el-table-column prop="maintenanceRemarks" label="维修备注" width="200" show-overflow-tooltip />
        <el-table-column prop="successCount" label="维修成功数量" />
        <el-table-column prop="maintenancePerson" label="维修人员" />
        <el-table-column prop="maintenanceContact" label="维修人员联系方式" />
        <el-table-column prop="quantity" label="维修设备数量" />
        <el-table-column prop="createdAt" label="创建时间" width="180">
            <template slot-scope="scope">{{scope.row.createdAt|formatDate}}</template>
        </el-table-column>
        <el-table-column prop="updatedAt" label="更新时间" width="180">
            <template slot-scope="scope">{{scope.row.updatedAt|formatDate}}</template>
        </el-table-column>
        <el-table-column label="操作" width="240" fixed="right">
          <template slot-scope="scope">
            <el-button v-if="userInfo.role === 'SADMIN'" size="mini" type="danger" @click="handleDelete(scope.$index, scope.row)">删除</el-button>
            <el-button v-if="userInfo.role !== 'EXPERIMENTER'" size="mini" type="primary" @click="openEditDialog(scope.row)">填写/修改维修结果</el-button>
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
      <!-- 维修结果填写 弹出栏 -->
      <el-dialog title="填写维修结果" :visible.sync="editDialogVisible" width="40%">
        <el-form :model="editForm" label-width="130px">
          <el-form-item label="设备名称">
            <el-input v-model="editForm.equipmentName" disabled></el-input>
          </el-form-item>
          <el-form-item label="上报人姓名">
            <el-input v-model="editForm.userName" disabled></el-input>
          </el-form-item>
          <el-form-item label="故障描述">
            <el-input v-model="editForm.faultDescription" disabled></el-input>
          </el-form-item>
          <el-form-item label="待维修设备数量">
            <el-input-number v-model="editForm.quantity" disabled></el-input-number>
          </el-form-item>
          <el-form-item label="维修成功数量">
            <el-input-number v-model="editForm.successCount" :min="0" :max="editForm.quantity"></el-input-number>
          </el-form-item>
          <el-form-item label="维修费用">
            <el-input v-model="editForm.maintenanceCost"></el-input>
          </el-form-item>
          <el-form-item label="维修备注">
            <el-input type="textarea" v-model="editForm.maintenanceRemarks" rows="4" resize="none"></el-input>
          </el-form-item>
          <el-form-item label="维修人员">
            <el-input v-model="editForm.maintenancePerson"></el-input>
          </el-form-item>
          <el-form-item label="维修人员联系方式">
            <el-input v-model="editForm.maintenanceContact"></el-input>
          </el-form-item>
        </el-form>
        <div slot="footer" class="dialog-footer">
          <el-button @click="editDialogVisible = false">取消</el-button>
          <el-button type="primary" @click="handleSave">保存</el-button>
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
  name: 'maintenanceRecordManager',
  components: { Pagination },
  inject: ['userInfo'],
  data() {
    return {
      urlPrefix: '/maintenanceRecord',// URL 前缀
      pageTitle: '维修记录',
      listLoading: true,
      listQuery: {
        currentPage: 1,
        pageSize: 10,
        equipmentNameModel: '',
        maintenanceStatus: ''
      },
      dialogForm: {
        id: '',
        equipmentId: '',
        userId: '',
        reporter: '',
        faultDescription: '',
        maintenanceStatus: '',
        maintenanceCost: '',
        maintenanceRemarks: '',
        maintenancePerson: '',
        maintenanceContact: '',
        quantity: '',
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
      editDialogVisible: false,
      editForm: {
        id: '',
        equipmentName: '',
        equipmentId: '',
        userId: '',
        userName: '',
        faultDescription: '',
        maintenanceStatus: '',
        successCount: 0,
        quantity: 0,
        maintenanceCost: '',
        maintenanceRemarks: '',
        maintenancePerson: '',
        maintenanceContact: ''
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
        // if(this.userInfo.role === 'EXPERIMENTER'){
        //     this.listQuery.userId = this.userInfo.id
        // }else{
        //     this.listQuery.userId = ''
        // }
      this.listLoading = true
      Request.get(`${this.urlPrefix}/page`, {
        params: {
          currentPage: this.listQuery.currentPage,
          size: this.listQuery.pageSize,
          equipmentNameModel: this.listQuery.equipmentNameModel,
          maintenanceStatus: this.listQuery.maintenanceStatus,
          userId: this.listQuery.userId
          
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
      this.listQuery.equipmentNameModel = '';
      this.listQuery.userId = '';
      this.listQuery.maintenanceStatus = '';
      this.fetchData()
    },
    exportTable(type) {
      if (this.tableData.length) {
        const params = {
          header: ['id', '关联设备表的id', '上报人id', '上报人姓名', '故障描述', '维修状态', '维修费用', '维修备注', '维修人员', '维修人员联系方式', '申请维修的设备数量', '记录创建时间', '记录更新时间'],
          key: ['id', 'equipmentId', 'userId', 'reporter', 'faultDescription', 'maintenanceStatus', 'maintenanceCost', 'maintenanceRemarks', 'maintenancePerson', 'maintenanceContact', 'quantity', 'createdAt', 'updatedAt'],
          data: this.tableData,
          autoWidth: true,
          fileName: '维修记录数据表',
          bookType: type
        };
        excel.exportDataToExcel(params);
        this.exportVisible = false;
      }
    },
    openEditDialog(row) {
      this.editForm = JSON.parse(JSON.stringify(row));
      this.editForm.equipmentName = row.equipment.nameModel;
      this.editForm.userName = row.user.name;
      this.editForm.successCount = row.quantity;
      this.editDialogVisible = true;
    },
    handleSave() {
        
        
      if (this.editForm.successCount === 0) {
        this.editForm.maintenanceStatus = 'ALL_FAILED';
      } else if (this.editForm.successCount < this.editForm.quantity) {
        this.editForm.maintenanceStatus = 'PARTIAL_FAILED';
      } else if (this.editForm.successCount === this.editForm.quantity) {
        this.editForm.maintenanceStatus = 'SUCCESS';
      }

      Request.put(`${this.urlPrefix}/${this.editForm.id}`, this.editForm).then(response => {
        if (response.code === '0') {
          this.$message({
            type: 'success',
            message: '更新成功!'
          });
          this.editDialogVisible = false;
          this.fetchData();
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

    formatMaintenanceStatus(status) {
      const map = {
        'PENDING': '待维修',
        'SUCCESS': '维修成功',
        'PARTIAL_FAILED': '部分维修失败',
        'ALL_FAILED': '全部维修失败',
      }
      return map[status] || '';
    },
    statusColor(status) {
      const map = {
        'PENDING': 'primary',
        'SUCCESS': 'success',
        'PARTIAL_FAILED': 'warning',
        'ALL_FAILED': 'danger',

      }
      return map[status] || '';
    }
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