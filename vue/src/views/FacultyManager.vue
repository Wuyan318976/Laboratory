<template>
  <div class="page-wrapper">
    <el-card shadow="always">
      <!-- 操作栏 -->
      <div class="control-btns">
        <el-popconfirm title="确认删除?" @confirm="batchDelete">
          <template #reference>
            <el-button type="danger" size="medium" style="background-color: red;border-color: red;">批量删除</el-button>
          </template>
        </el-popconfirm>
        <el-button type="primary" size="medium" @click="openDialog" style="float:right;background-color: blue;border-color: blue;">添加学院</el-button>
        <el-button type="primary" size="medium" @click="exportVisible = true"
          style="float:right;margin-right: 10px;background-color: blue;border-color: blue;">导出数据</el-button>
      </div>
      <!-- 查询栏 -->
      <el-form ref="searchForm" :inline="true" :model="listQuery" label-width="90px" class="search-form">
        <!-- 学院名称 -->
        <el-form-item label="学院名称">
          <el-input v-model="listQuery.name" placeholder="请输入学院名称" />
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
        <el-table-column prop="id" label="id"  width="60"/>
        <el-table-column prop="name" label="学院名称" />
        <el-table-column prop="dean" label="院长姓名" width="100" />
        <el-table-column prop="contactInfo" label="学院联系方式" />
        <el-table-column prop="description" label="详细描述" width="200" show-overflow-tooltip/>
        <el-table-column label="操作" width="230" fixed="right">
          <template slot-scope="scope">
            <el-button size="mini" @click="openDialog(scope.row)">编辑</el-button>
            <el-button size="mini" type="danger" @click="handleDelete(scope.$index, scope.row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>
      <!-- 分页栏 -->
      <Pagination :total="total" :page.sync="listQuery.currentPage" :limit.sync="listQuery.pageSize" @pagination="fetchData" />
      <!-- 新增/编辑 弹出栏 -->
      <el-dialog :title="dialogForm.id ? `修改学院信息` : `添加学院`" :visible.sync="formVisible" width="35%" class="dialog-form">
        <el-form ref="dialogForm" :model="dialogForm" :rules="formRules" label-width="120px">

          <el-form-item label="学院名称" prop="name">
            <el-input v-model="dialogForm.name" />
          </el-form-item>
          <el-form-item label="院长姓名" prop="dean">
            <el-input v-model="dialogForm.dean" />
          </el-form-item>
          <el-form-item label="学院联系方式" prop="contactInfo">
            <el-input v-model="dialogForm.contactInfo" />
          </el-form-item>
          <el-form-item label="详细描述" prop="description">
            <el-input type="textarea" v-model="dialogForm.description" rows="3" resize="none"/>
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
  name: 'facultyManager',
  components: { Pagination },
  data() {
    return {
      urlPrefix: '/faculty',// URL 前缀
      pageTitle: '学院管理',
      listLoading: true,
      listQuery: {
        currentPage: 1,
        pageSize: 10,
        name: ''
      },
      dialogForm: {
        id: '',
        name: '',
        dean: '',
        contactInfo: '',
        description: '',
      },
      total: 0,
      tableData: [],
      multipleSelection: [],
      formVisible: false,
      formRules: {
        name: [
          { required: true, message: '学院名称不能为空', trigger: 'blur' }
        ],
        dean: [
          { required: true, message: '院长姓名不能为空', trigger: 'blur' }
        ],
        contactInfo: [
          { required: true, message: '学院联系方式不能为空', trigger: 'blur' }
        ]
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
      this.listLoading = true
      Request.get(`${this.urlPrefix}/page`, {
        params: {
          currentPage: this.listQuery.currentPage,
          size: this.listQuery.pageSize,
          name: this.listQuery.name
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
      this.listQuery.name = ''
      this.fetchData()
    },
    handleSave(formName) {
      this.$refs[formName].validate(valid => {
        if (valid) {
          const requestMethod = this.dialogForm.id ? Request.put : Request.post;
          const url = this.dialogForm.id ? `${this.urlPrefix}/${this.dialogForm.id}` : this.urlPrefix;
          requestMethod(url, this.dialogForm).then(response => {
            if (response.code == 0) {
              this.$message({
                showClose: true,
                message: this.dialogForm.id ? '更新成功' : '添加成功',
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
          header: ['id', '学院名称', '院长姓名', '学院联系方式', '详细描述'],
          key: ['id', 'name', 'dean', 'contactInfo', 'description'],
          data: this.tableData,
          autoWidth: true,
          fileName: '学院数据表',
          bookType: type
        };
        excel.exportDataToExcel(params);
        this.exportVisible = false;
      }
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