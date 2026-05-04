<template>
  <div class="page-wrapper">
    <el-card shadow="always">
      <!-- 操作栏 -->
      <div class="control-btns">
        <el-popconfirm  title="确认删除?" @confirm="batchDelete">
          <template #reference>
            <el-button  type="danger" size="medium" style="background-color: red;border-color: red;">批量删除</el-button>
          </template>
        </el-popconfirm>
        <el-button type="primary" size="medium" @click="openDialog" style="float:right;background-color: blue;border-color: blue;">添加实验室</el-button>
        <el-button type="primary" size="medium" @click="exportVisible = true"
          style="float:right;margin-right: 10px;background-color: blue;border-color: blue;">导出数据</el-button>
      </div>
      <!-- 查询栏 -->
      <el-form ref="searchForm" :inline="true" :model="listQuery" label-width="90px" class="search-form">
        <el-form-item label="实验室名称">
          <el-input v-model="listQuery.name" placeholder="请输入实验室名称" />
        </el-form-item>
        <el-form-item>
          <!-- 学院-->
          <el-form-item label="学院">
            <el-select v-model="listQuery.facultyId" placeholder="请选择学院" filterable>
              <el-option v-for="item in facultyList" :key="item.id" :label="item.name" :value="item.id" />
            </el-select>
          </el-form-item>
          <el-button type="primary" size="medium" style="background-color: blue;border-color: blue;" @click="onSubmit">查询</el-button>
        </el-form-item>
        <el-form-item>
          <el-button type="danger" size="medium" style="background-color: red;border-color: red;" @click="onReset">重置</el-button>
        </el-form-item>
      </el-form>
      <el-table ref="multipleTable" v-loading="listLoading" :data="tableData" @selection-change="handleSelectionChange">
        <el-table-column type="selection" width="60" />
        <el-table-column prop="name" label="实验室名称" width="150" show-overflow-tooltip/>
        <el-table-column prop="facultyId" label="所属学院" />
        <el-table-column prop="faculty.name" label="所属学院名称" width="150" show-overflow-tooltip/>
        <el-table-column prop="location" label="实验室位置" width="150" show-overflow-tooltip/>
        <el-table-column prop="area" label="实验室面积" width="100" />
        <el-table-column prop="peopleCount" label="实验室人数" width="100" />
        <!-- 规章制度，点击后以弹窗展示 -->
        <el-table-column label="规章制度">
          <template slot-scope="scope">
            <!-- <el-button type="text" @click="openRegulationDialog(scope.row)">查看</el-button> -->
            <el-tag type="success" size="small" @click="openRegulationDialog(scope.row)" style="cursor: pointer;">查看</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="adminId" label="负责人id" />
        <el-table-column prop="admin.name" label="负责人姓名" width="100" />
        <el-table-column prop="contactInfo" label="联系方式" width="150" show-overflow-tooltip/>
        <el-table-column label="实验室图片" width="140">
          <template slot-scope="scope">
            <el-image
              v-if="scope.row.imageUrl"
              :src="formatImageUrl(scope.row.imageUrl)"
              style="width: 48px; height: 48px; border-radius: 4px;"
              fit="cover"
              :preview-src-list="[formatImageUrl(scope.row.imageUrl)]"
            />
            <el-tag v-else type="info" size="small">未上传</el-tag>
          </template>
        </el-table-column>
        <!-- 状态 -->
        <el-table-column prop="status" label="状态">
          <template slot-scope="scope">
            <el-tag :type="scope.row.status|statusColor">{{ scope.row.status|formatStatus }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="description" label="详细描述" width="200" show-overflow-tooltip />
        <el-table-column label="操作" width="200" fixed="right">
          <template slot-scope="scope">
            <el-button size="mini" @click="openDialog(scope.row)">编辑</el-button>
            <el-button size="mini" type="danger" @click="handleDelete(scope.$index, scope.row)">删除</el-button>
        
          </template>
        </el-table-column>
      </el-table>
      <!-- 分页栏 -->
      <Pagination :total="total" :page.sync="listQuery.currentPage" :limit.sync="listQuery.pageSize" @pagination="fetchData" />
      <!-- 新增/编辑 弹出栏 -->
      <el-dialog :title="dialogForm.id ? `编辑实验室` : `添加实验室`" :visible.sync="formVisible" width="60%" class="dialog-form">
        <el-form ref="dialogForm" :model="dialogForm" :rules="formRules" label-width="110px" class="lab-form-grid">
          <el-form-item label="实验室名称" prop="name" class="half-item">
            <el-input v-model="dialogForm.name" />
          </el-form-item>
          <el-form-item label="所属学院" prop="facultyId" class="half-item">
            <el-select v-model="dialogForm.facultyId" placeholder="请选择学院" filterable style="width: 100%;">
              <!-- 格式ID:id-姓名 -->
              <el-option v-for="item in facultyList" :key="item.id" :label='"ID:"+item.id + "-" + item.name' :value="item.id" />
            </el-select>
          </el-form-item>
          <el-form-item label="实验室位置" prop="location" class="half-item">
            <el-input v-model="dialogForm.location" />
          </el-form-item>
          <el-form-item label="实验室面积" prop="area" class="half-item">
            <el-input-number v-model="dialogForm.area" :min="0" :precision="2" :step="1" style="width: 90%;" />
          </el-form-item>
          <el-form-item label="实验室人数" prop="peopleCount" class="half-item">
            <el-input-number v-model="dialogForm.peopleCount" :min="0" :step="1" style="width: 90%;" />
          </el-form-item>
          <el-form-item label="负责人" prop="adminId" class="half-item">
            <el-select v-model="dialogForm.adminId" placeholder="请选择负责人">
              <!-- 格式ID:id-姓名 -->
              <el-option v-for="item in adminList" :key="item.id" :label='"ID:"+item.id + "-" + item.name' :value="item.id" />
            </el-select>
          </el-form-item>
          <el-form-item label="联系方式" prop="contactInfo" class="half-item">
            <el-input v-model="dialogForm.contactInfo" />
          </el-form-item>
          <el-form-item label="状态" prop="status" class="half-item">
            <el-select v-model="dialogForm.status" placeholder="请选择状态">
              <el-option value="AVAILABLE" label="正常使用" />
              <el-option value="OUT_OF_SERVICE" label="停用" />
            </el-select>
          </el-form-item>
          <!-- 规章制度 -->
          <el-form-item label="规章制度" prop="regulation" class="full-item">
            <el-input type="textarea" v-model="dialogForm.regulation" rows="5" resize="none" />
          </el-form-item>
          <el-form-item label="详细描述" prop="description" class="full-item">
            <el-input type="textarea" v-model="dialogForm.description" rows="3" resize="none" />
          </el-form-item>
          <el-form-item label="实验室图片" class="full-item">
            <el-upload
              class="lab-image-uploader"
              :action="uploadAction"
              :headers="uploadHeaders"
              :show-file-list="false"
              accept="image/*"
              :before-upload="beforeImageUpload"
              :on-success="handleImageUploadSuccess"
              :on-error="handleImageUploadError"
            >
              <el-button size="small" type="primary" plain>点击上传图片</el-button>
            </el-upload>
            <div v-if="dialogForm.imageUrl" class="lab-image-preview-wrapper">
              <img :src="formatImageUrl(dialogForm.imageUrl)" class="lab-image-preview" />
            </div>
            <div class="image-upload-tip">支持 JPG/PNG/GIF，大小不超过 5MB</div>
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

      <!-- 规章制度 弹出栏 -->
      <el-dialog title="规章制度" :visible.sync="regulationDialogVisible" width="30%" @close="regulationDialogVisible = false;regulationContent = ''">
        <div class="regulation-content">
          <p>{{ regulationContent }}</p>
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
  name: 'laboratoryManager',
  components: { Pagination },
  inject: ['userInfo'],
  data() {
    return {
      urlPrefix: '/laboratory',// URL 前缀
      pageTitle: '实验室',
      listLoading: true,
      listQuery: {
        currentPage: 1,
        pageSize: 10,
        name: '',
        facultyId: ''
      },
      dialogForm: {
        id: '',
        name: '',
        facultyId: '',
        faculty: {
          name: '',
          id: ''
        },
        location: '',
        area: null,
        adminId: '',
        admin: {
          name: '',
          id: ''
        },
        contactInfo: '',
        description: '',
        imageUrl: '',
        peopleCount: 0,

      },
      total: 0,
      tableData: [],
      multipleSelection: [],
      formVisible: false,
      formRules: {
        name: [
          { required: true, message: '实验室名称不能为空', trigger: 'blur' }
        ],
        facultyId: [
          { required: true, message: '学院不能为空', trigger: 'blur' }
        ],
        adminId: [
          { required: true, message: '负责人不能为空', trigger: 'blur' }
        ],
        contactInfo: [
          { required: true, message: '联系方式不能为空', trigger: 'blur' }
        ],
        location: [
          { required: true, message: '实验室位置不能为空', trigger: 'blur' }
        ],
        area: [
          { required: true, message: '实验室面积不能为空', trigger: 'change' },
          { type: 'number', message: '实验室面积必须为数字', trigger: 'change' }
        ],
        peopleCount: [
          { required: true, message: '实验室人数不能为空', trigger: 'change' }
        ]
      },
      isSubmit: false,
      exportVisible: false,
      facultyList: [],
      adminList: [],
      labList: [],

      regulationDialogVisible: false,
      regulationContent: '',
      uploadAction: '/api/laboratory/upload/img',

    }
  },
  created() {
    this.fetchData()
    this.loadFacultyList()
    this.loadAdminList()
    this.loadLabList()
  },
  methods: {
    // 实验室规章制度
    openRegulationDialog(row) {
      this.regulationContent = row.regulation
      this.regulationDialogVisible = true
    },
    loadLabList() {
      Request.get('/laboratory').then(response => {
        this.labList = response.data
      })
    },
    loadFacultyList() {
      Request.get('/faculty').then(response => {
        this.facultyList = response.data
      })
    },
    loadAdminList() {
      Request.get('/user/role/ADMIN').then(response => {
        this.adminList = response.data
      })
    },
    handleSelectionChange(val) {
      this.multipleSelection = val.map(v => v.id)
    },
    openDialog(row = {}) {
      this.dialogForm = {
        id: row.id || '',
        name: row.name || '',
        facultyId: row.facultyId || '',
        faculty: row.faculty || { name: '', id: '' },
        location: row.location || '',
        area: row.area === null || row.area === undefined || row.area === '' ? null : Number(row.area),
        peopleCount: row.peopleCount ?? 0,
        adminId: row.adminId || '',
        admin: row.admin || { name: '', id: '' },
        contactInfo: row.contactInfo || '',
        description: row.description || '',
        regulation: row.regulation || '',
        status: row.status || 'AVAILABLE',
        imageUrl: row.imageUrl || ''
      }
      this.formVisible = true
    },
    formatImageUrl(url) {
      if (!url) return ''
      if (/^https?:\/\//i.test(url) || url.startsWith('/api/')) {
        return url
      }
      return `/api${url.startsWith('/') ? url : `/${url}`}`
    },
    beforeImageUpload(file) {
      const isImage = file.type.startsWith('image/')
      const isLt5M = file.size / 1024 / 1024 < 5
      if (!isImage) {
        this.$message.error('只能上传图片文件')
      }
      if (!isLt5M) {
        this.$message.error('图片大小不能超过 5MB')
      }
      return isImage && isLt5M
    },
    handleImageUploadSuccess(response) {
      if (response.code === '0') {
        this.dialogForm.imageUrl = response.data
        this.$message.success('图片上传成功')
        return
      }
      this.$message.error(response.msg || '图片上传失败')
    },
    handleImageUploadError() {
      this.$message.error('图片上传失败')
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
          name: this.listQuery.name,
          facultyId: this.listQuery.facultyId,
          currentPage: this.listQuery.currentPage,
          size: this.listQuery.pageSize,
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
      this.listQuery.facultyId = ''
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
          header: ['id', '实验室名称', '所属学院ID', '实验室位置', '实验室面积', '实验室人数', '负责人', '联系方式', '详细描述'],
          key: ['id', 'name', 'facultyId', 'location', 'area', 'peopleCount', 'adminId', 'contactInfo', 'description'],
          data: this.tableData,
          autoWidth: true,
          fileName: '实验室数据表',
          bookType: type
        };
        excel.exportDataToExcel(params);
        this.exportVisible = false;
      }
    },
  },
  computed: {
    uploadHeaders() {
      const user = sessionStorage.getItem('user')
      if (!user) return {}
      const token = JSON.parse(user).token
      return token ? { token } : {}
    }
  },

   filters: {
    formatStatus(status) {
      // map 实验室状态，枚举类型，包括正常使用和停用
      const statusMap = {
        AVAILABLE: '正常使用',
        OUT_OF_SERVICE: '停用'
      };
      return statusMap[status] || '未知';
    },
    statusColor(status) {
      // map 实验室状态，枚举类型，包括正常使用和停用
      const statusMap = {
        AVAILABLE: 'success',
        OUT_OF_SERVICE: 'danger'
      };
      return statusMap[status] || 'info';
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
    .lab-form-grid {
      display: flex;
      flex-wrap: wrap;
      justify-content: space-between;
    }

    .half-item {
      width: 48%;
    }

    .full-item {
      width: 100%;
    }

    .el-input,
    .el-select,
    .el-input-number {
      width: 100% !important;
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

  .lab-image-uploader {
    cursor: pointer;
  }

  .lab-image-preview {
    width: 178px;
    height: 120px;
    object-fit: cover;
    border-radius: 6px;
  }

  .image-upload-tip {
    color: #909399;
    font-size: 12px;
    margin-top: 6px;
  }

  .lab-image-preview-wrapper {
    margin-top: 10px;
    width: 178px;
    border: 1px solid #ebeef5;
    border-radius: 6px;
    padding: 4px;
    background: #fafafa;
  }

  @media (max-width: 992px) {
    .dialog-form {
      .half-item {
        width: 100%;
      }
    }
  }
}
</style>