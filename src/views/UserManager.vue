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
  
          <el-button type="primary" size="medium" @click="handleCreate" style="float:right;background-color: blue;border-color: blue;">添加用户</el-button>
  
          <el-button type="primary" size="medium" @click="exportVisible = true"
            style="float:right;margin-right: 10px;background-color: blue;border-color: blue;">导出数据</el-button>
  
        </div>
        <!-- 查询栏 -->
        <el-form ref="searchForm" :inline="true" :model="listQuery" label-width="90px" class="search-form">
          <el-form-item label="用户名">
            <el-input v-model="listQuery.username" placeholder="用户名" />
          </el-form-item>
          <el-form-item label="姓名">
            <el-input v-model="listQuery.name" placeholder="姓名" />
          </el-form-item>
          <el-form-item v-show="userInfo.role == 'SADMIN'" label="角色">
            <el-select v-model="listQuery.role" placeholder="请选择角色">
  
              <el-option label="超级管理员" value="SADMIN"></el-option>
              <el-option label="实验人员" value="EXPERIMENTER"></el-option>
              <el-option label="管理员" value="ADMIN"></el-option>
  
            </el-select>
          </el-form-item>
  

  
          <el-form-item>
            <el-button type="primary" size="medium" style="background-color: blue;border-color: blue;" @click="onSubmit">查询</el-button>
          </el-form-item>
          <el-form-item>
            <el-button type="danger" size="medium" style="background-color: red;border-color: red;" @click="onReset">重置</el-button>
          </el-form-item>
        </el-form>
  
        <!-- 表格栏 -->
        <el-table ref="multipleTable" v-loading="listLoading" :data="tableData" @selection-change="handleSelectionChange">
          <el-table-column type="selection" width="60" />
          <el-table-column prop="id" label="编号" width="80" sortable />
          <el-table-column prop="username" label="用户名" />
          <el-table-column prop="name" label="姓名" />
          <el-table-column label="角色">
            <template slot-scope="scope">
              <el-tag :type="scope.row.role == 'ADMIN' ? 'warning' : 'success'" size="small">{{ scope.row.role | formatRole }}</el-tag>
            </template>
          </el-table-column>
 
          <el-table-column prop="phone" label="电话" show-overflow-tooltip width="150" />
          <el-table-column prop="email" label="邮箱" show-overflow-tooltip width="200" />
       
          <!-- 帐号状态 -->
          <el-table-column prop="status" label="帐号状态">
            <template slot-scope="scope">
              <el-tag :type="scope.row.status | statusTagColor" size="small">{{ scope.row.status | formatStatus }}</el-tag>
            </template>
          </el-table-column>
          <el-table-column label="操作" width="200" fixed="right">
            <template slot-scope="scope">
              <el-button size="mini" @click="handleEdit(scope.$index, scope.row)">编辑</el-button>
              <el-button size="mini" type="danger" @click="handleDelete(scope.$index, scope.row)">删除</el-button>
            </template>
          </el-table-column>
        </el-table>
        <!-- 分页栏 -->
        <Pagination :total="total" :page.sync="listQuery.currentPage" :limit.sync="listQuery.pageSize" @pagination="fetchData" />
        <!-- 新增/编辑 弹出栏 -->
        <el-dialog :title="dialogForm.id ? '修改用户信息' : '添加用户'" :visible.sync="formVisible" width="30%" class="dialog-form">
          <el-form ref="dialogForm" :model="dialogForm" :rules="formRules" label-width="100px">
            <el-form-item label="用户名" prop="username">
              <el-input v-model="dialogForm.username" />
            </el-form-item>
            <el-form-item label="姓名" prop="name">
              <el-input v-model="dialogForm.name" />
            </el-form-item>
            <el-form-item v-if="userInfo.role == 'SADMIN'" label="角色" prop="role">
              <el-select v-model="dialogForm.role" placeholder="请选择角色">
                <el-option label="实验人员" value="EXPERIMENTER"></el-option>
                <el-option label="管理员" value="ADMIN"></el-option>
              </el-select>
            </el-form-item>
   
            <el-form-item label="电话" prop="phone">
              <el-input v-model="dialogForm.phone" />
            </el-form-item>
            <el-form-item label="邮箱" prop="email">
              <el-input v-model="dialogForm.email" />
            </el-form-item>
    
            <!-- 若是编辑,则审核操作 -->
            <el-form-item v-if="dialogForm.id" label="审核状态" prop="status">
              <el-select v-model="dialogForm.status" placeholder="请选择审核状态">
                <el-option label="审核通过" value="REVIEW_SUCCESS"></el-option>
                <el-option label="审核失败" value="REVIEW_FAILED"></el-option>
                <!-- 审核中不可选 -->
                <el-option label="审核中" value="PENDING_REVIEW" disabled></el-option>
              </el-select>
            </el-form-item>
            <div class="footer-item">
              <el-button @click="formVisible = false">取 消</el-button>
              <el-button type="primary" :disabled="isSubmit" @click="handleSave('dialogForm')">确 定</el-button>
            </div>
          </el-form>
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
  import Upload from '../components/Upload/index.vue'
  import Hints from '../components/Hints/index.vue'
  import Request from '../utils/request.js'

  export default {
    inject: ['userInfo'],
    name: 'UserManager',
    components: { Pagination, Upload, Hints },
    data() {
      return {
        // 数据列表加载动画
        listLoading: true,
        // 查询列表参数对象
        listQuery: {
          name: undefined,
          username: undefined,
          role: undefined,
          currentPage: 1,
          pageSize: 10
  
        },
        avatarPreviewUrl: '',
        // 新增/编辑提交表单对象
        dialogForm: {
          id: undefined, // 如果是编辑用户，可能需要这个字段来标识用户
          username: undefined, // 用户名
          password: undefined, // 密码
          name: undefined, // 姓名
              role: undefined, // 角色
          phone: undefined, // 电话
          email: undefined, // 邮箱
        },
  
        // 数据总条数
        total: 0,
        // 表格数据数组
        tableData: [],
        // 多选数据暂存数组
        multipleSelection: [],
        // 新增/编辑 弹出框显示/隐藏
        formVisible: false,
        categoryList: [],
        // 导入数据 弹出框 关闭事件
        // 表单校验 trigger: ['blur', 'change'] 为多个事件触发
        formRules: {
          username: [
            { required: true, message: '请输入用户名', trigger: 'blur' },
            { min: 3, max: 20, message: '长度在 3 到 20 个字符', trigger: 'blur' }
          ],
          name: [
            { required: true, message: '请输入姓名', trigger: 'blur' },
          ],
          role: [
            { required: true, message: '请选择角色', trigger: 'change' },
          ],

          phone: [
            { validator: this.validatePhone, trigger: 'blur' }
          ],
          email: [
            { type: 'email', message: '请输入有效的邮箱地址', trigger: ['blur', 'change'] }
          ],
        },
        // 防止多次连续提交表单
        isSubmit: false,
  
        // 导出文件格式
        filesFormat: '.txt, .csv, .xls, .xlsx',
        // 导出数据 弹出框显示/隐藏
        exportVisible: false
      }
    },
    created() {
      this.fetchData()
    },
    methods: {
      // 多选操作
      handleSelectionChange(val) {
        this.multipleSelection = val.map(v => v.id)
      },
      // 新建数据
      handleCreate() {
        this.formVisible = true
        this.dialogForm = {}
  
      },
      getRoleName(role) {
        switch (role) {
          case 'SADMIN': return "超级管理员";
          case 'EXPERIMENTER': return "实验人员";
          case 'ADMIN': return "管理员";
          default: return "未知";
        }
      },
      // 编辑数据
      handleEdit(index, row) {
        this.dialogForm = JSON.parse(JSON.stringify(row)); // Load existing user data
        this.formVisible = true;
  
      },
  
      // 删除数据
      handleDelete(index, row) {
        console.log(index, row)
        this.$confirm('此操作将删除选中数据, 是否继续?', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(() => {
          Request.delete("/user/delete/" + row.id).then(response => {
            if (response.code === '0') {
              this.$message({
                type: 'success',
                message: '删除成功!'
              })
              this.onReset()
            } else {
              this.$message({
                type: 'error',
                message: response.msg || '删除失败!'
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
      // 批量删除
      batchDelete() {
        if (this.multipleSelection.length < 1) {
          this.$message({
            message: '请先选择要删除的数据！',
            type: 'warning'
          })
        } else {
          console.log("deleteIDS：" + this.multipleSelection);
          Request.delete(`/user/deleteBatch?ids=${this.multipleSelection.join(',')}`).then(res => {
            if (res.code === '0') {
              this.$message({
                showClose: true,
                message: '批量删除成功',
                type: 'success'
              });
              this.onReset()
            }
            else {
              this.$message({
                showClose: true,
                message: res.msg,
                type: 'error',
              });
            }
          })
  
        }
      },
  
      // 获取数据列表
      fetchData() {
        console.log("currentPage:" + this.listQuery.currentPage + "  size:" + this.listQuery.size)
        this.listLoading = true
        Request.get("/user/page", {
          params: {
            username: this.listQuery.username,
            name: this.listQuery.name,
            role: this.listQuery.role,
            currentRole: this.userInfo.role,
            currentPage: this.listQuery.currentPage,
            size: this.listQuery.pageSize,
          }
        }).then(response => {
          const data = response.data;
          console.log(data)
          console.log("res:" + response.code)
          if (response.code === '0') {
            this.total = data.total
            this.tableData = data.records
            console.log("TableData" + this.tableData)
          }
  
        })
        this.listLoading = false
  
      },
      // 查询数据
      onSubmit() {
        this.listQuery.currentPage = 1
        this.fetchData()
      },
      onReset() {
        this.listQuery.currentPage = 1
        this.listQuery.pageSize = 10;
        this.listQuery.name = "";
        this.listQuery.username = "";
        this.listQuery.role = "";
        this.fetchData()
      },
  
  
      handleSave(formName) {
        this.$refs[formName].validate(valid => {
          if (valid) {
            const request = this.dialogForm.id ? Request.put(`/user/${this.dialogForm.id}`, this.dialogForm) : Request.post("/user", this.dialogForm);
            request.then(response => {
              if (response.code == 0) {
                this.$message({
                  showClose: true,
                  message: this.dialogForm.id ? '更新成功' : '用户添加成功，默认密码为：123456',
                  type: 'success',
                });
                this.fetchData();
                this.formVisible = false;
              } else {
                this.$message({
                  showClose: true,
                  message: response.msg,
                  type: 'error',
                });
              }
            });
          } else {
            console.log('表单验证失败!');
            this.isSubmit = false;
          }
        });
      },
      // 导出数据--excle格式
      exportTable(type) {
        if (this.tableData.length) {
          const params = {
            header: ['编号', '用户名', '姓名','角色',  '电话', '邮箱'],
            key: ['id', 'username', 'name',  'role', 'phone', 'email'],
            data: this.tableData,
            autoWidth: true,
            fileName: '用户数据表',
            bookType: type
          }
          excel.exportDataToExcel(params)
          this.exportVisible = false
        }
      },
    },
    filters: {
      formatRole(role) {
        // 使用map函数
        const roleMap = {
          'SADMIN': "超级管理员",
          'EXPERIMENTER': "实验人员",
          'ADMIN': "管理员",
        };
        return roleMap[role] || "未知";
  
      },
      formatStatus(status) {
        // 'PENDING_REVIEW','REVIEW_SUCCESS','REVIEW_FAILED'
        const statusMap = {
          'PENDING_REVIEW': "审核中",
          'REVIEW_SUCCESS': "审核通过",
          'REVIEW_FAILED': "审核失败",
        };
        return statusMap[status] || "未知";
      },
      // 帐号状态tag颜色
      statusTagColor(status) {
        const statusMap = {
          'PENDING_REVIEW': "warning",
          'REVIEW_SUCCESS': "success",
          'REVIEW_FAILED': "danger",
        };
        return statusMap[status] || "warning";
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
      margin-bottom: 20px;
      text-align: left;
    }
    .search-form {
      margin-bottom: 15px;
      text-align: left;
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
  
    .upload-box,
    .export-data {
      width: 300px;
      margin: 0 auto 30px;
    }
  
    .upload-box {
      width: 156px;
  
      .files-upload {
        color: #20a0ff;
      }
    }
  
    .hints {
      font-size: 12px;
      color: #aaa;
      text-align: center;
    }
  }
  
  .avatar-uploader .el-upload {
    cursor: pointer;
    position: relative;
    overflow: hidden;
  }
  
  .avatar-uploader-icon {
    font-size: 28px;
    border: 1.5px dashed #d9d9d9;
    background-color: rgba(255, 255, 255, 0.479);
    border-radius: 6px;
    color: #006aff;
    width: 178px;
    height: 178px;
    line-height: 178px;
    transition: 0.5s;
    text-align: center;
    border-radius: 50%;
  }
  
  .avatar {
    width: 178px;
    height: 178px;
    display: block;
    border-radius: 50%;
  }
  </style>