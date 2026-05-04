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
        <el-table-column prop="equipmentId" label="设备id" />
        <el-table-column prop="equipment.nameModel" label="设备名称" width="150" show-overflow-tooltip />
        <el-table-column v-if="userInfo.role !== 'EXPERIMENTER'" prop="userId" label="用户id" />
        <el-table-column v-if="userInfo.role !== 'EXPERIMENTER'" prop="user.name" label="用户姓名" width="100" show-overflow-tooltip />
        <el-table-column prop="feedbackContent" label="反馈描述" />
        <el-table-column prop="feedbackTime" label="反馈时间" width="180">
            <template slot-scope="scope">{{scope.row.feedbackTime|formatDate}}</template>
        </el-table-column>
        <el-table-column prop="status" label="处理进度" width="120">
          <template slot-scope="scope">
            <el-tag size="small" :type="scope.row.status|statusColor">{{ scope.row.status|formatStatus}}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="contactInfo" label="反馈人联系方式" />
        <el-table-column prop="replyContent" label="反馈回复" />
        <el-table-column prop="replyTime" label="回复时间" width="180">
            <template slot-scope="scope">{{scope.row.replyTime|formatDate}}</template>
        </el-table-column>
        <el-table-column prop="replyUserId" label="回复人id" />
        <!-- 回复人 -->
        <el-table-column prop="replyUser.name" label="回复人姓名" width="100" show-overflow-tooltip />
        <el-table-column v-if="userInfo.role !== 'EXPERIMENTER'" label="操作" width="200" fixed="right">
          <template slot-scope="scope">
            <el-button size="mini" v-if="!scope.row.replyUserId || scope.row.replyUserId === userInfo.id" @click="openDialog(scope.row)">反馈处理</el-button>
            <el-button v-if="userInfo.role === 'SADMIN'" size="mini" type="danger" @click="handleDelete(scope.$index, scope.row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>
      <!-- 分页栏 -->
      <Pagination :total="total" :page.sync="listQuery.currentPage" :limit.sync="listQuery.pageSize" @pagination="fetchData" />
      <!-- 编辑 弹出栏 -->
      <el-dialog :title="`反馈处理`" :visible.sync="formVisible" width="30%" class="dialog-form">
        <el-form ref="dialogForm" :model="dialogForm" :rules="formRules" label-width="100px">
  
          <el-form-item label="设备名称" prop="equipmentId">
            <el-input v-model="dialogForm.equipment.nameModel" disabled />
          </el-form-item>
          <el-form-item label="用户姓名" prop="userId">
            <el-input v-model="dialogForm.user.name" disabled />
          </el-form-item>
          <el-form-item label="反馈描述" prop="feedbackContent">
            <el-input v-model="dialogForm.feedbackContent" disabled />
          </el-form-item>
      
          <el-form-item label="反馈人联系方式" prop="contactInfo">
            <el-input v-model="dialogForm.contactInfo" disabled />
          </el-form-item>
          <el-form-item label="处理进度" prop="status">
            <!-- <el-input v-model="dialogForm.status" /> -->
             <!-- 下拉，已处理OK，未处理PENDING -->
             <el-select v-model="dialogForm.status" placeholder="请选择处理进度">
              <el-option label="已处理" value="OK" />
              <el-option label="未处理" value="PENDING" />
            </el-select>
          </el-form-item>
     
          <el-form-item label="反馈回复" prop="replyContent">
            <el-input type="textarea" v-model="dialogForm.replyContent" rows="4" resize="none" />
          </el-form-item>
    
          <el-form-item label="回复人id" prop="replyUserId">
            <el-input v-model="dialogForm.replyUserId" disabled />
          </el-form-item>
        </el-form>
        <div slot="footer" class="dialog-footer">
          <el-button @click="formVisible = false">取 消</el-button>
          <el-button type="primary" :disabled="isSubmit" @click="handleSave('dialogForm')">确 定</el-button>
        </div>
      </el-dialog>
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
  name: 'equipmentFeedbackManager',
  components: { Pagination },
  inject: ['userInfo'],
  data() {
    return {
      urlPrefix: '/equipmentFeedback',// URL 前缀
      pageTitle: '反馈记录',
      listLoading: true,
      listQuery: {
        currentPage: 1,
        pageSize: 10,
        equipmentNameModel: '',
        userId: '',
        replyUserId: ''
      },
      dialogForm: {
        id: '',
        equipmentId: '',
        equipment: {
          nameModel: ''
        },
        userId: '',
        user: {
          name: ''
        },
        feedbackContent: '',
        feedbackTime: '',
        status: '',
        contactInfo: '',
        replyContent: '',
        replyTime: '',
        replyUserId: '',
        replyUser: {
          name: ''
        },
      },
      total: 0,
      tableData: [],
      multipleSelection: [],
      formVisible: false,
      formRules: {
        // Add form validation rules here
      },
      isSubmit: false,
      exportVisible: false
    }
  },
  created() {
    this.fetchData()
  },
  methods: {
    handleSelectionChange(val) {
      this.multipleSelection = val.map(v => v.id)
    },
    openDialog(row) {
      this.dialogForm = { ...row }
      this.dialogForm.replyUserId = this.userInfo.id;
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
      if(this.userInfo.role === 'ADMIN'){
        this.listQuery.replyUserId = this.userInfo.id
      }else{
        this.listQuery.replyUserId = ''
      }
      this.listLoading = true
      Request.get(`${this.urlPrefix}/page`, {
        params: {
          currentPage: this.listQuery.currentPage,
          size: this.listQuery.pageSize,
          equipmentNameModel: this.listQuery.equipmentNameModel,
          userId: this.listQuery.userId,
          replyUserId: this.listQuery.replyUserId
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
      this.listQuery.replyUserId = '';
      this.fetchData()
    },
    handleSave(formName) {
      this.$refs[formName].validate(valid => {
        if (valid) {
          this.dialogForm.replyTime = new Date().toISOString();
          const requestMethod = Request.put;
          const url = `${this.urlPrefix}/${this.dialogForm.id}`;
          requestMethod(url, this.dialogForm).then(response => {
            if (response.code == 0) {
              this.$message({
                showClose: true,
                message: '更新成功',
                type: 'success',
              });
              this.fetchData()
              this.formVisible = false
            } else {
              this.$message({
                showClose: true,
                message: response.msg,
                type: 'error',
              });
            }
          });
        }
      });
    },
    exportTable(type) {
      if (this.tableData.length) {
        const params = {
          header: ['id', '设备id', '用户id', '反馈描述', '反馈时间', '处理进度', '反馈人联系方式', '反馈回复', '回复时间', '回复人id'],
          key: ['id', 'equipmentId', 'userId', 'feedbackContent', 'feedbackTime', 'status', 'contactInfo', 'replyContent', 'replyTime', 'replyUserId'],
          data: this.tableData,
          autoWidth: true,
          fileName: '反馈记录数据表',
          bookType: type
        };
        excel.exportDataToExcel(params);
        this.exportVisible = false;
      }
    }
  },
  filters: {
    statusColor(status) {
      const map = {
        'OK': 'success',
        'PENDING': 'primary',
      }
      return map[status] || '';
    },
    formatStatus(status) {
      const map = {
        'OK': '已处理',
        'PENDING': '未处理',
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