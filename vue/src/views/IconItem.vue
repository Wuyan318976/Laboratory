<template>
    <div class="page-wrapper">
        <el-card shadow="always">
            <!-- 操作栏 -->
            <div class="control-btns">
                <el-popconfirm title="确认删除?" @confirm="batchDelete">
                    <template #reference>
                        <el-button type="danger" size="medium"
                            style="background-color: red;border-color: red;">批量删除</el-button>

                    </template>
                </el-popconfirm>

                <el-button type="primary" size="medium" @click="handleCreate"
                    style="float:right;background-color: blue;border-color: blue;">新增菜单项</el-button>

                <el-button type="primary" size="medium" @click="exportVisible = true"
                    style="float:right;margin-right: 10px;background-color: blue;border-color: blue;">导出数据</el-button>

            </div>
            <!-- 查询栏 -->
            <el-form ref="searchForm" :inline="true" :model="listQuery" label-width="90px" class="search-form">
                <el-form-item label="菜单标题">
                    <el-input v-model="listQuery.itemKey" placeholder="icon名称" />
                </el-form-item>
                <el-form-item>
                    <el-button type="primary" size="medium" style="background-color: blue;border-color: blue;"
                        @click="onSubmit">查询</el-button>
                </el-form-item>
                <el-form-item>
                    <el-button type="danger" size="medium" style="background-color: red;border-color: red;"
                        @click="onReset">重置</el-button>
                </el-form-item>
            </el-form>
            <!-- 表格栏 -->
            <el-table ref="multipleTable" v-loading="listLoading" :data="tableData" tooltip-effect="dark" row-key="id"
                style="width: 100%" size="medium" border>
                <el-table-column prop="id" label="id"></el-table-column>
                <el-table-column prop="itemKey" label="名称"></el-table-column>
                <el-table-column prop="itemValue" label="值"></el-table-column>
                <el-table-column label="图标" align="center">
                    <template slot-scope="scope">
                        <i :class="scope.row.itemValue" />
                    </template>
                    <!-- <el-input v-model="dialogForm.itemValue" autocomplete="off"></el-input> -->
                </el-table-column>
                <el-table-column prop="description" label="描述"></el-table-column>
                <el-table-column prop="createTime" label="创建时间"></el-table-column>
                <el-table-column prop="updateTime" label="更新时间"></el-table-column>
                <el-table-column label="操作" width="200">
                    <template slot-scope="scope">
                        <el-button size="small" type="primary" class="el-icon-edit"
                            @click="handleEdit(scope.row)">编辑</el-button>
                        <el-button size="small" type="danger" @click="handleDelete(scope.row.id)">删除</el-button>
                    </template>
                </el-table-column>
            </el-table>

            <!-- 分页栏 -->
            <Pagination :total="total" :page.sync="listQuery.currentPage" :limit.sync="listQuery.pageSize"
                @pagination="fetchData" />
            <!-- 新增/编辑 弹出栏 -->





            <el-dialog title="修改菜单项" :visible.sync="formVisibleEdit" width="30%">
                <el-form :model="dialogForm" :rules="formRules" ref="dialogForm">
                    <!-- 字典类型Code，用于标识字典类型，这里假设是固定的，如果是可变的，可以添加相应的选择器 -->
                    <el-form-item label="字典类型Code">
                        <el-input v-model="dialogForm.dictTypeCode" autocomplete="off" :disabled="true"></el-input>
                    </el-form-item>
                    <el-form-item label="字典键" :label-width="formLabelWidth" prop="itemKey">
                        <el-input v-model="dialogForm.itemKey" autocomplete="off"></el-input>
                    </el-form-item>
                    <el-form-item label="字典值" :label-width="formLabelWidth" prop="itemValue">
                        <el-input v-model="dialogForm.itemValue" autocomplete="off"></el-input>
                    </el-form-item>

                    <el-form-item label="字典描述" :label-width="formLabelWidth" prop="description">
                        <el-input v-model="dialogForm.description" autocomplete="off"></el-input>
                    </el-form-item>
                    <!-- 移除菜单路径、页面路径、排序和菜单分配相关字段，因为它们与字典项不相关 -->
                </el-form>
                <div slot="footer" class="dialog-footer">
                    <el-button @click="formVisible = false">取 消</el-button>
                    <el-button type="primary" :disabled="isSubmit" @click="saveDictItem('dialogForm')">确 定</el-button>
                </div>
            </el-dialog>

            <el-dialog title="新增菜单项" :visible.sync="formVisibleAdd" width="30%">
                <el-form :model="dialogForm" :rules="formRules" ref="dialogForm">
                    <!-- 字典类型Code，用于标识字典类型，这里假设是固定的，如果是可变的，可以添加相应的选择器 -->
                    <el-form-item label="字典类型">
                        <el-input v-model="dialogForm" autocomplete="off" :disabled="true"></el-input>
                    </el-form-item>
                    <el-form-item label="字典名称" :label-width="formLabelWidth" prop="itemKey">
                        <el-input v-model="dialogForm.itemKey" autocomplete="off"></el-input>
                    </el-form-item>
                    <el-form-item label="字典值" :label-width="formLabelWidth" prop="itemValue">
                        <el-input v-model="dialogForm.itemValue" autocomplete="off"></el-input>
                    </el-form-item>
                    <el-form-item label="字典图标" :label-width="formLabelWidth" prop="icon">
                        <el-input v-model="dialogForm.icon" autocomplete="off"></el-input>
                        <!-- 这里可以添加一个图标预览区域 -->
                    </el-form-item>
                    <el-form-item label="字典描述" :label-width="formLabelWidth" prop="description">
                        <el-input v-model="dialogForm.description" autocomplete="off"></el-input>
                    </el-form-item>
                    <!-- 移除菜单路径、页面路径、排序和菜单分配相关字段，因为它们与字典项不相关 -->
                </el-form>
                <div slot="footer" class="dialog-footer">
                    <el-button @click="formVisibleAdd = false">取 消</el-button>
                    <el-button type="primary" :disabled="isSubmit" @click="handleAdd('dialogForm')">确 定</el-button>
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
import Upload from '../components/Upload/index.vue'
import Hints from '../components/Hints/index.vue'
import Request from '../utils/request.js'
export default {
    name: 'IconDict',
    components: { Pagination, Upload, Hints },
    data() {
        return {
            // 数据列表加载动画
            listLoading: true,
            formLabelWidth: '80px',

            // 查询列表参数对象
            listQuery: {
                itemKey: undefined,
                currentPage: 1,
                pageSize: 10
            },
            // 新增/编辑提交表单对象
            dialogForm: {
                id: undefined, // 需要有id字段以区分新增和编辑
                dictTypeCode: 'icon', // 字典类型Code，这里假设是固定的
                itemKey: '',
                itemValue: '',
                description: '',
            },

            // 数据总条数
            total: 0,
            // 表格数据数组
            tableData: [],
            // 多选数据暂存数组
            multipleSelection: [],
            // 新增/编辑 弹出框显示/隐藏
            formVisible: false,
            formVisibleAdd: false,
            formVisibleEdit: false,
            // 导入数据 弹出框 关闭事件
            // 表单校验 trigger: ['blur', 'change'] 为多个事件触发
            formRules: {
                itemKey: [
                    { required: true, message: '字典键不能为空', trigger: 'blur' },
                    { min: 1, max: 20, message: '字典键长度必须在1到20个字符之间', trigger: 'blur' }
                ],
                itemValue: [
                    { required: true, message: '字典值不能为空', trigger: 'blur' },
                    { min: 1, max: 50, message: '字典值长度必须在1到50个字符之间', trigger: 'blur' }
                ],

                description: [
                    { max: 100, message: '描述内容不能超过100个字符', trigger: 'blur' }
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
            this.formVisibleAdd = true
            this.dialogForm = {}
            this.dialogForm.dictTypeCode = "icon"

        },
        // 编辑数据
        handleEdit(row) {
            this.dialogForm = JSON.parse(JSON.stringify(row))
            this.formVisibleEdit = true

        },
        cancel() {
            this.$message.success('取消操作成功');
        },
        // 删除数据
        handleDelete(index, row) {
            console.log(index, row)
            this.$confirm('此操作将删除选中数据, 是否继续?', '提示', {
                confirmButtonText: '确定',
                cancelButtonText: '取消',
                type: 'warning'
            }).then(() => {
                Request.delete("/dictitem/deleteById/" + row.id).then(response => {
                    if (response.code == 0) {
                        this.$message({
                            type: 'success',
                            message: '删除成功!'
                        })
                        this.fetchData()
                    } else {
                        this.$message({
                            type: 'danger',
                            errpr: '删除失败!'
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
                Request.delete(`/dictitem/deleteBatch?ids=${this.multipleSelection.join(',')}`).then(res => {
                    if (res.code === '0') {
                        this.$message({
                            showClose: true,
                            message: '批量删除成功',
                            type: 'success'
                        });
                        this.fetchData()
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

            Request.get("/dictitem/findPage", {
                params: {
                    code: "icon",
                    itemKey: this.listQuery.itemKey,
                    currentPage: this.listQuery.currentPage,
                    size: this.listQuery.pageSize,
                }
            }).then(response => {
                console.log("----------loading page---------------------")
                const data = response.data;
                console.log(data)
                console.log("res:" + response.code)
                if (response.code === '0') {
                    this.total = data.total
                    this.tableData = data.records
                    console.log(this.tableData)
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
            this.listQuery.itemKey = "";
            this.fetchData()
        },


        handleAdd(formName) {
            this.$refs[formName].validate(valid => {
                if (valid) {
                    Request.post("/dictitem/save", this.dialogForm).then(response => {
                        console.log(response);
                        if (response.code == 0) {
                            this.$message({
                                showClose: true,
                                message: '添加成功',
                                type: 'success',
                            });
                        } else {
                            this.$message({
                                showClose: true,
                                message: '添加失败',
                                type: 'error',
                            });
                        }

                    });
                    this.formVisibleAdd = false
                    return true;
                } else {
                    console.log('表单验证失败!');
                    this.isSubmit = false
                    return false
                }
            })
        },
        handleEditSave(formName) {
            this.$refs[formName].validate(valid => {
                if (valid) {
                    console.log("dialogForm:" + this.dialogForm.id)
                    Request.put("/dictitem/" + this.dialogForm.id, this.dialogForm).then(response => {
                        console.log(response);
                        if (response.code == 0) {
                            this.$message({
                                showClose: true,
                                message: '更新成功',
                                type: 'success',
                            });
                            this.formVisibleEdit = false
                            // this.$emit("update:user", this.userInfo)
                            // this.$emit("update:menuList",)
                            this.fetchData()
                        } else {
                            this.$message({
                                showClose: true,
                                message: '更新失败',
                                type: 'error',
                            });
                        }
                    });

                } else {

                }
            });
        },

        // 导出数据--excle格式
        exportTable(type) {
            if (this.tableData.length) {
                const params = {
                    header: ['菜单ID', '菜单名', '菜单路径', '菜单图标', '描述', '父级菜单ID', '页面路径', '排序', '菜单所属角色'], // 修改表头以匹配类属性
                    key: ['id', 'name', 'path', 'icon', 'description', 'pid', 'pagePath', 'sortNum', 'role'], // 修改key以匹配类属性
                    data: this.tableData, // 假定this.tableData已经是格式化好的数组，每个元素是一个菜单对象
                    autoWidth: true,
                    fileName: '菜单数据表',
                    bookType: type
                }
                excel.exportDataToExcel(params)
                this.exportVisible = false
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
        margin-bottom: 20px;
        text-align: left;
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
    ::v-deep .search-form {
        padding-bottom: 0px !important;
        // height: auto;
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
</style>