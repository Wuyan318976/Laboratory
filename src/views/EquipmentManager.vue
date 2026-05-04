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
        <el-button type="primary" size="medium" @click="openDialog" style="float:right;background-color: blue;border-color: blue;">添加实验设备</el-button>
        <el-button type="primary" size="medium" @click="exportVisible = true"
          style="float:right;margin-right: 10px;background-color: blue;border-color: blue;">导出数据</el-button>
      </div>
      <!-- 查询栏 -->
      <el-form ref="searchForm" :inline="true" :model="listQuery" label-width="90px" class="search-form">
        <el-form-item label="设备名称及型号">
          <el-input v-model="listQuery.nameModel" placeholder="请输入设备名称及型号" />
        </el-form-item>
        <!-- 实验室 -->
        <el-form-item label="实验室">
          <el-select v-model="listQuery.labId" placeholder="请选择实验室">
            <el-option v-for="item in labData" :key="item.id" :label="item.name" :value="item.id" filterable />
          </el-select>
        </el-form-item>
        <!-- 设备分类 -->
        <el-form-item label="设备分类">
          <el-select v-model="listQuery.categoryId" placeholder="请选择设备分类">
            <el-option v-for="item in categoryData" :key="item.id" :label="item.name" :value="item.id" filterable />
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
        <el-table-column prop="nameModel" label="设备名称及型号"  width="120" show-overflow-tooltip/>
        <el-table-column prop="specifications" label="设备规格"  width="150" show-overflow-tooltip/>
        <el-table-column prop="manufacturer" label="生产厂家"  width="120" show-overflow-tooltip/>
        <el-table-column prop="purchaseDate" label="购置日期" width="150">
            <template slot-scope="scope">{{ scope.row.purchaseDate|formatDate(false) }}

            </template>
        </el-table-column>
        <el-table-column prop="price" label="设备价格" />
        <el-table-column prop="category.name" label="设备分类"  width="120" />
        <!--  设备总数-->
        <el-table-column prop="count" label="设备总数" />
        <!-- 可用设备数量 -->
         <el-table-column prop="availableCount" label="可用设备数量" width="120"/>
         <!-- 正在维修设备数量 -->
         <!-- @Schema(description = "维修中")
    private Integer underRepairCount;
    // 停用
    @Schema(description = "停用")
    private Integer outOfServiceCount; -->
    <el-table-column prop="underRepairCount" label="维修设备数量"  width="120"/>
    <el-table-column prop="outOfServiceCount" label="停用设备数量"  width="120"/>
        <el-table-column prop="description" label="详细描述"  width="200" show-overflow-tooltip/>
        <el-table-column prop="lab.name" label="实验室"  width="120" show-overflow-tooltip/>
        <el-table-column prop="createdAt" label="创建时间" width="200" >
            <template slot-scope="scope">{{ scope.row.createdAt|formatDate }}

            </template>
        </el-table-column>
        <el-table-column prop="updatedAt" label="更新时间" width="200" >
            <template slot-scope="scope">{{ scope.row.updatedAt|formatDate }}

            </template>
        </el-table-column>
        <el-table-column label="操作" width="200" fixed="right" >
          <template slot-scope="scope">
            <el-button size="mini" @click="openDialog(scope.row)">编辑</el-button>
            <el-button size="mini" type="danger" @click="handleDelete(scope.$index, scope.row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>
      <!-- 分页栏 -->
      <Pagination :total="total" :page.sync="listQuery.currentPage" :limit.sync="listQuery.pageSize" @pagination="fetchData" />
      <!-- 新增/编辑 弹出栏 -->
      <el-dialog :title="dialogForm.id ? `编辑实验设备` : `添加实验设备`" :visible.sync="formVisible" width="35%" class="dialog-form">
        <el-form ref="dialogForm" :model="dialogForm" :rules="formRules" label-width="130px">
    
          <el-form-item label="设备名称及型号" prop="nameModel">
            <el-input v-model="dialogForm.nameModel" />
          </el-form-item>
          <el-form-item label="设备规格" prop="specifications">
            <el-input v-model="dialogForm.specifications" />
          </el-form-item>
          <el-form-item label="生产厂家" prop="manufacturer">
            <el-input v-model="dialogForm.manufacturer" />
          </el-form-item>
          <el-form-item label="购置日期" prop="purchaseDate">
            <el-date-picker v-model="dialogForm.purchaseDate" type="date" placeholder="请选择购置日期"  value-format="yyyy-MM-dd" />
          </el-form-item>
          <el-form-item label="设备价格" prop="price">
            <el-input v-model="dialogForm.price" />
          </el-form-item>
          <el-form-item label="设备分类ID" prop="categoryId">
            <!-- ID:id-name -->
            <el-select v-model="dialogForm.categoryId" placeholder="请选择设备分类" filterable>
              <el-option v-for="item in categoryData" :key="item.id" :label="'ID:'+item.id+'-'+item.name" :value="item.id" filterable />
            </el-select>
          </el-form-item>

          <el-form-item label="详细描述" prop="description">
            <el-input type="textarea" v-model="dialogForm.description" rows="3" resize="none" />
          </el-form-item>
          <el-form-item label="实验室" prop="labId">
            <el-select v-model="dialogForm.labId" placeholder="请选择实验室" filterable>
              <el-option v-for="item in labData" :key="item.id" :label="'ID:'+item.id+'-'+item.name" :value="item.id" filterable />
            </el-select>
          </el-form-item>
          <el-form-item  label="设备总数" prop="count">
            <el-input-number v-model="dialogForm.count" :min="1"  />
          </el-form-item>
          <!-- 可用设备数量 -->
          <el-form-item label="可用设备数量" prop="availableCount">
            <el-input-number v-model="dialogForm.availableCount" :min="0" />
          </el-form-item>
          <!-- 正在维修设备数量 -->
          <el-form-item label="正在维修设备数量" prop="underRepairCount">
            <el-input-number v-model="dialogForm.underRepairCount" :min="0" />
          </el-form-item>
          <!-- 停用设备数量 -->
          <el-form-item label="停用设备数量" prop="outOfServiceCount">
            <el-input-number v-model="dialogForm.outOfServiceCount" :min="0" />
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
  name: 'equipmentManager',
  components: { Pagination },
  data() {
    return {
      urlPrefix: '/equipment',// URL 前缀
      pageTitle: '实验设备',
      listLoading: true,
      listQuery: {
        currentPage: 1,
        pageSize: 10,
        nameModel: '',
        labId: '',
        categoryId: '',
        status: ''
      },
      dialogForm: {
        id: '',
        nameModel: '',
        specifications: '',
        manufacturer: '',
        purchaseDate: '',
        price: '',
        count: '',
        availableCount: '',
        underRepairCount: '',
        outOfServiceCount: '',
        categoryId: '',
        category:{
            id: '',
            name: '',
    
        },
        status: '',
        description: '',
        labId: '',
        lab:{
            id: '',
            name: '',

        },
        createdAt: '',
        updatedAt: '',
        addCount: 1, // Default to 1
      },
      total: 0,
      tableData: [],
      multipleSelection: [],
      formVisible: false,
      formRules: {
        nameModel: [
          { required: true, message: '请输入设备名称及型号', trigger: 'blur' }
        ],
        labId: [
          { required: true, message: '请选择实验室', trigger: 'blur' }
        ],
        categoryId: [
          { required: true, message: '请选择设备分类', trigger: 'blur' }
        ],
        count: [
          { required: true, message: '请输入设备数量', trigger: 'blur' }
        ],
        availableCount: [
          { required: true, message: '请输入可用设备数量', trigger: 'blur' },
          { validator: (rule, value, callback) => {
            const total = Number(value) + Number(this.dialogForm.underRepairCount || 0) + Number(this.dialogForm.outOfServiceCount || 0);
            if (total > Number(this.dialogForm.count)) {
              callback(new Error('可用设备数量+正在维修设备数量+停用设备数量不能大于总数量'));
            } else {
              callback();
            }
          }, trigger: 'blur' }
        ],
        underRepairCount: [
          { required: true, message: '请输入正在维修设备数量', trigger: 'blur' },
          { validator: (rule, value, callback) => {
            const total = Number(this.dialogForm.availableCount || 0) + Number(value) + Number(this.dialogForm.outOfServiceCount || 0);
            if (total > Number(this.dialogForm.count)) {
              callback(new Error('可用设备数量+正在维修设备数量+停用设备数量不能大于总数量'));
            } else {
              callback();
            }
          }, trigger: 'blur' }
        ],
        outOfServiceCount: [
          { required: true, message: '请输入停用设备数量', trigger: 'blur' },
          { validator: (rule, value, callback) => {
            const total = Number(this.dialogForm.availableCount || 0) + Number(this.dialogForm.underRepairCount || 0) + Number(value);
            if (total > Number(this.dialogForm.count)) {
              callback(new Error('可用设备数量+正在维修设备数量+停用设备数量不能大于总数量'));
            } else {
              callback();
            }
          }, trigger: 'blur' }
        ],
      },
      isSubmit: false,
      exportVisible: false,
      categoryData: [],
      labData: []
    }
  },
  created() {
    this.fetchData()
    this.fetchCategoryData()
    this.fetchLabData()
  },
  methods: {
    getDefaultDialogForm() {
      return {
        id: '',
        nameModel: '',
        specifications: '',
        manufacturer: '',
        purchaseDate: '',
        price: '',
        count: 1,
        availableCount: 1,
        underRepairCount: 0,
        outOfServiceCount: 0,
        categoryId: '',
        category: {
          id: '',
          name: '',
        },
        status: '',
        description: '',
        labId: '',
        lab: {
          id: '',
          name: '',
        },
        createdAt: '',
        updatedAt: '',
        addCount: 1,
      }
    },
    fetchCategoryData() {
      Request.get('/equipmentCategory').then(response => {
        this.categoryData = response.data
      })
    },
    fetchLabData() {
      Request.get('/laboratory').then(response => {
        this.labData = response.data
      })
    },
    handleSelectionChange(val) {
      this.multipleSelection = val.map(v => v.id)
    },
    openDialog(row = {}) {
      this.dialogForm = {
        ...this.getDefaultDialogForm(),
        ...row
      }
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
          nameModel: this.listQuery.nameModel,
          labId: this.listQuery.labId,
          categoryId: this.listQuery.categoryId,
          status: this.listQuery.status,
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
      this.listQuery.nameModel = ''
      this.listQuery.labId = ''
      this.listQuery.categoryId = ''
      this.listQuery.status = ''
      this.fetchData()
    },
    handleSave(formName) {
      this.$refs[formName].validate(valid => {
        if (valid) {
          const requestMethod = this.dialogForm.id ? Request.put : Request.post;
          const url = this.dialogForm.id ? `${this.urlPrefix}/${this.dialogForm.id}` : this.urlPrefix;
          
          const requests = [];
          const count = this.dialogForm.id ? 1 : (Number(this.dialogForm.addCount) || 1);
          
          for (let i = 0; i < count; i++) {
            // const formData = { ...this.dialogForm };
            // if (!this.dialogForm.id) {
            //   formData.nameModel += ` ${i + 1}号`;
            // }
            requests.push(requestMethod(url, this.dialogForm));
          }
          
          Promise.all(requests).then(responses => {
            const success = responses.every(response => response.code == 0);
            if (success) {
              this.$message({
                showClose: true,
                message: this.dialogForm.id ? '更新成功' : '添加成功',
                type: 'success',
              });
              this.fetchData();
              this.formVisible = false;
            } else {
              this.$message({
                showClose: true,
                message: '部分或全部操作失败',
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
          header: ['id', '设备名称及型号', '设备规格', '生产厂家', '购置日期', '设备价格', '设备分类ID', '设备状态', '详细描述', '实验室ID', '创建时间', '更新时间'],
          key: ['id', 'nameModel', 'specifications', 'manufacturer', 'purchaseDate', 'price', 'categoryId', 'status', 'description', 'labId', 'createdAt', 'updatedAt'],
          data: this.tableData,
          autoWidth: true,
          fileName: '实验设备数据表',
          bookType: type
        };
        excel.exportDataToExcel(params);
        this.exportVisible = false;
      }
    }
  },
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