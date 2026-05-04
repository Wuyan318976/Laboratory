<template>
    <div class="user-info" style="display: flex; width: 100%; justify-content: center;">
      <el-card style="width: 40%;margin:20px">

 
        <el-form :model="userInfo" :rules="rules" ref="userInfoForm" label-width="80px">
          <el-form-item label="用户名：" prop="username" style="width: 100%;">
            <el-input v-model="userInfo.username" disabled></el-input>
          </el-form-item>
          <el-form-item label="姓名：" prop="name" style="width: 100%;">
            <el-input v-model="userInfo.name"></el-input>
          </el-form-item>
          <el-form-item label="邮箱：" prop="email" style="width: 100%;">
            <el-input v-model="userInfo.email"></el-input>
          </el-form-item>
          <el-form-item label="电话：" prop="phone" style="width: 100%;">
            <el-input v-model="userInfo.phone"></el-input>
          </el-form-item>

      
          <el-form-item label="角色：" style="width: 100%;">
  
              <el-tag type="success">{{ getRoleName(userInfo.role) }}</el-tag>
    
          </el-form-item>
          <div style="text-align: center;">
            <el-button size="small" type="success" @click="update">保存</el-button>
          </div>
        </el-form>
      </el-card>
    </div>
  </template>
  
  <script>
  import request from '@/utils/request';
  export default {
    name: 'PersonInfo',
    components: {  },
    inject: ['userInfo'],
    created() {

    },
    data() {
      return {

  
        rules: {
          name: [
            { required: true, message: '姓名不能为空', trigger: 'blur' },
            { min: 2, max: 10, message: '姓名长度必须在2到10个字符之间', trigger: 'blur' }
          ],

          email: [
            { required: true, message: '邮箱不能为空', trigger: 'blur' },
            { type: 'email', message: '请输入正确的邮箱地址', trigger: ['blur', 'change'] }
          ],
          phone: [
            { required: true, message: '电话不能为空', trigger: 'blur' },
            { pattern: /^1[3-9]\d{9}$/, message: '请输入正确的手机号码', trigger: 'blur' }
          ],
        },
      };
    },
  
    methods: {

      getRoleName(role) {
        // 'ADMIN','STAFF','VISITOR' map
        const roleMap = {
          'SADMIN': '超级管理员',
          'EXPERIMENTER': '实验人员',
          'ADMIN': '管理员'
        }
        return roleMap[role]
  
      },
      update() {
        this.$refs.userInfoForm.validate((valid) => {
          if (valid) {
      
            request.put("/user/" + this.userInfo.id, this.userInfo).then(response => {
              if (response.code == '0') {
                this.$message({
                  type: 'success',
                  message: '信息保存成功!',
                })
                sessionStorage.setItem("user", JSON.stringify(this.userInfo))
                this.$emit("update:user", this.userInfo)
  
              } else {
                this.$message({
                  type: 'error',
                  message: response.msg
                })
              }
            })
          } else {
            console.error('表单验证失败!');
            return false;
          }
        });
      }
    }
  };
  </script>
  
  <style scoped>
  div /deep/.el-form-item__label {
    font-weight: bold;
  }
  
  div /deep/.el-upload {
    border-radius: 50%;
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