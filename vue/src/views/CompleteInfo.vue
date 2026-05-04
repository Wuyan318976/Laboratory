<template>
    <el-card class="complete-info-box">
      <div class="complete-info-title">
        <h2 class="title-text">完善个人信息</h2>
      </div>
      <el-form ref="completeInfoForm" :model="completeInfoForm" :rules="rules" :hide-required-asterisk="true" :inline-message="false" label-width="80px">
  
 
  
        <el-form-item label="姓名：" prop="name">
          <el-input v-model="completeInfoForm.name" placeholder="请输入真实姓名" />
        </el-form-item>

        <!-- 电话号码 -->
        <el-form-item label="电话：" prop="phone">
          <el-input v-model="completeInfoForm.phone" placeholder="请输入电话号码" />
        </el-form-item>
        <!-- 提交按钮 -->
        <el-form-item>
          <el-button type="primary" style="width: 100%;" @click="onCompleteInfo">提交</el-button>
        </el-form-item>
      </el-form>
    </el-card>
  </template>
  
  <script>
  import request from '@/utils/request';

  export default {
    name: 'CompleteInfo',
    created() {
      const registerUser = this.$route.query.registerUser;
      if (registerUser) {
        // 使用 Object.assign 或展开运算符复制对象
        Object.assign(this.completeInfoForm, registerUser);
        console.log("----------------------------------------------------")
        console.log(registerUser)
        console.log("----------------------------------------------------")
        console.log(this.completeInfoForm)
      }
    },
    data() {
      return {

        fileList: [],
        completeInfoForm: {
          name: '', // 用户姓名

          phone: '' // 电话号码
        },
        rules: {
 
          name: [
            { required: true, message: '请输入您的姓名', trigger: 'blur' },
            { min: 2, max: 5, message: '姓名长度在 2 到 5 个字符', trigger: 'blur' }
          ],
          phone: [
            { required: true, message: '请输入电话号码', trigger: 'blur' },
            { pattern: /^1[3-9]\d{9}$/, message: '电话号码格式不正确', trigger: 'blur' }
          ]
        }
      };
    },
    methods: {
  
  
      onCompleteInfo() {
        this.$refs.completeInfoForm.validate((valid) => {
          if (valid) {

            request.put("/user/" + this.completeInfoForm.id, this.completeInfoForm).then(response => {
              if (response.code == '0') {
                this.$message({
                  type: 'success',
                  message: '信息保存成功!',
                })
                setTimeout(() => {
                  this.$router.push({
                    path: '/login',
  
                  });
                }, 1000);
  
              } else {
                this.$message({
                  type: 'error',
                  message: response.msg
                })
              }
            })
  
          } else {
            console.error('信息提交失败: 表单校验失败');
            return false;
          }
        });
      }
    }
  };
  </script>
  
  <style scoped>
  .avatar-uploader .el-upload .avatar-uploader-icon:hover {
    border-color: #409eff;
    transition: 0.5s;
  }
  
  .avatar-uploader-icon {
    font-size: 28px;
    border: 1.5px dashed #d9d9d9;
    background-color: rgba(255, 255, 255, 0.479);
    border-radius: 6px;
    color: #006aff;
    width: 100px;
    height: 100px;
    line-height: 100px;
    transition: 0.5s;
    text-align: center;
  }
  
  .avatar {
    width: 100px;
    height: 100px;
    display: block;
    border-radius: 6px;
    transition: 0.5s;
  }
  
  /* 样式根据需要进行调整 */
  .complete-info-box {
    width: 300px;
    padding: 20px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    border-radius: 5px;
    background-color: rgba(255, 255, 255, 0.8);
    /* 半透明背景 */
  }
  
  .complete-info-title {
    text-align: center;
    margin-bottom: 20px;
  }
  
  .complete-info-text {
    font-weight: bold;
  }
  </style>