<template>
  <div class="register-container">
    <div class="form-header">
      <h2>创建账号</h2>
      <p>加入实验室预约管理系统</p>
    </div>
    
    <el-form ref="registerForm" :model="registerForm" :rules="rules" class="register-form">
      <el-form-item prop="username">
        <el-input 
          v-model="registerForm.username" 
          placeholder="用户名" 
          prefix-icon="el-icon-user"
          class="custom-input">
        </el-input>
      </el-form-item>
      
      <el-form-item prop="password">
        <el-input 
          type="password" 
          v-model="registerForm.password" 
          placeholder="密码" 
          prefix-icon="el-icon-lock"
          class="custom-input">
        </el-input>
      </el-form-item>
      
      <el-form-item prop="email">
        <el-input 
          v-model="registerForm.email" 
          placeholder="邮箱" 
          prefix-icon="el-icon-message"
          class="custom-input">
        </el-input>
      </el-form-item>
      
      <el-form-item prop="role">
        <el-select 
          v-model="registerForm.role" 
          placeholder="请选择身份"
          class="custom-select">
          <el-option label="实验人员" value="EXPERIMENTER"></el-option>
          <el-option label="管理员" value="ADMIN"></el-option>
        </el-select>
      </el-form-item>
      
      <el-form-item>
        <el-button 
          type="primary" 
          class="register-button" 
          :loading="loading"
          @click="onRegister">
          注册
        </el-button>
      </el-form-item>
      
      <div class="form-footer">
        <span>已有账号？</span>
        <span class="login-link" @click="toLogin">返回登录</span>
      </div>
    </el-form>
  </div>
</template>

<script>
import ValidCode from "../components/Validate";
import request from "@/utils/request";
export default {
    name: 'Register',
    components: {
        ValidCode
    },
    data() {
        return {
            loading: false,
            registerForm: {
                username: '',
                password: '',
                email: '',
                role: 'EXPERIMENTER', // 默认为普通用户
            },
            rules: {
                username: [
                    { required: true, message: '请输入用户名', trigger: 'blur' },
                    { min: 3, max: 20, message: '长度在 3 到 20 个字符', trigger: 'blur' }
                ],
                password: [
                    { required: true, message: '请输入密码', trigger: 'blur' },
                    { min: 6, max: 20, message: '长度在 6 到 20 个字符', trigger: 'blur' }
                ],
                email: [
                    { required: true, message: '请输入邮箱', trigger: 'blur' },
                    { type: 'email', message: '请输入有效的邮箱地址', trigger: 'blur' }
                ],
                role: [
                    { required: true, message: '请选择身份', trigger: 'change' }
                ]
            }
        };
    },
    methods: {
        toLogin() {
            this.$router.push("/login");
        },
        onRegister() {
            this.$refs.registerForm.validate((valid) => {
                if (valid) {
                    this.loading = true;
                    request.post("/user", this.registerForm).then(res => {
                        this.loading = false;
                        if (res.code == '0') {
                            this.$message({
                                type: 'success',
                                message: "注册成功",
                            });
                            this.$router.push({
                                path: '/completeInfo',
                                query: { registerUser: res.data }
                            });
                        } else {
                            this.$message({
                                type: 'error',
                                message: res.msg
                            });
                        }
                    }).catch(() => {
                        this.loading = false;
                    });
                } else {
                    console.error('注册失败: 表单校验失败');
                    return false;
                }
            });
        }
    }
};
</script>

<style scoped>
.register-container {
  width: 100%;
  max-width: 400px;
}

.form-header {
  text-align: left;
  margin-bottom: 30px;
}

.form-header h2 {
  font-size: 28px;
  color: #333;
  margin-bottom: 8px;
  font-weight: 500;
}

.form-header p {
  font-size: 16px;
  color: #666;
  margin: 0;
}

.register-form {
  width: 100%;
}

.custom-input :deep(.el-input__inner) {
  height: 50px;
  border-radius: 8px;
  border: 1px solid #e0e0e0;
  padding-left: 45px;
  font-size: 15px;
  transition: all 0.3s;
}

.custom-input :deep(.el-input__inner:focus) {
  border-color: #409EFF;
  box-shadow: 0 0 0 2px rgba(64, 158, 255, 0.2);
}

.custom-input :deep(.el-input__prefix) {
  left: 15px;
  display: flex;
  align-items: center;
  height: 100%;
}

.custom-select {
  width: 100%;
}

.custom-select :deep(.el-input__inner) {
  height: 50px;
  border-radius: 8px;
  border: 1px solid #e0e0e0;
  padding-left: 15px;
  font-size: 15px;
  transition: all 0.3s;
}

.register-button {
  width: 100%;
  height: 50px;
  border-radius: 8px;
  font-size: 16px;
  font-weight: 500;
  letter-spacing: 1px;
  background: linear-gradient(135deg, #42B0FF 0%, #3880FF 100%);
  border: none;
  transition: transform 0.3s, box-shadow 0.3s;
  will-change: transform, box-shadow;
  backface-visibility: hidden;
  -webkit-font-smoothing: subpixel-antialiased;
}

.register-button:hover {
  transform: translateY(-2px);
  box-shadow: 0 5px 15px rgba(56, 128, 255, 0.3);
}

.form-footer {
  margin-top: 20px;
  text-align: center;
  font-size: 14px;
  color: #666;
}

.login-link {
  color: #3880FF;
  cursor: pointer;
  font-weight: 500;
  margin-left: 5px;
  transition: all 0.3s;
}

.login-link:hover {
  text-decoration: underline;
}
</style>