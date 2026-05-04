<template>
  <div class="login-container">
    <div class="form-header">
      <h2>欢迎登录</h2>
      <p>请输入您的账号信息</p>
    </div>
    
    <el-form ref="loginForm" :model="loginForm" :rules="rules" class="login-form">
      <el-form-item prop="username">
        <el-input 
          v-model="loginForm.username" 
          placeholder="用户名" 
          prefix-icon="el-icon-user"
          class="custom-input">
        </el-input>
      </el-form-item>
      
      <el-form-item prop="password">
        <el-input 
          type="password" 
          v-model="loginForm.password" 
          placeholder="密码" 
          prefix-icon="el-icon-lock"
          class="custom-input"
          @keyup.enter.native="onLogin">
        </el-input>
      </el-form-item>
      
      <el-form-item class="verification-code">
        <div class="code-container">
          <el-input 
            v-model="loginForm.validCode" 
            placeholder="验证码"
            class="code-input custom-input">
          </el-input>
          <ValidCode @input="createValidCode" class="code-image" />
        </div>
      </el-form-item>
      
      <el-form-item>
        <el-button 
          type="primary" 
          class="login-button" 
          :loading="loading"
          @click="onLogin">
          登录
        </el-button>
      </el-form-item>
      
      <div class="form-footer">
        <span>还没有账号？</span>
        <span class="register-link" @click="toRegister">立即注册</span>
      </div>
    </el-form>
  </div>
</template>

<script>
import ValidCode from "../components/Validate";
import request from "@/utils/request";
import {setRoutes} from "@/router";
document.title = "实验室预约管理系统";

export default {
    name: 'Login',
    components: {
        ValidCode
    },
    data() {
        return {
            validCode: '',
            loading: false,
            loginForm: {
                username: '',
                password: '',
                validCode: ''
            },
            rules: {
                username: [
                    { required: true, message: '请输入用户名', trigger: 'blur' },
                    { min: 3, max: 20, message: '长度在 3 到 20 个字符', trigger: 'blur' }
                ],
                password: [
                    { required: true, message: '请输入密码', trigger: 'blur' },
                    { min: 6, max: 20, message: '长度在 6 到 20 个字符', trigger: 'blur' }
                ]
            }
        };
    },
    methods: {
        toRegister(){
            this.$router.push("/register");
        },
        createValidCode(data) {
            this.validCode = data
        },
        onLogin() {
            this.$refs.loginForm.validate((valid) => {
                if (valid) {
                    this.loading = true;
                    
                    // Uncomment this section if you want to validate the code
                    if (!this.loginForm.validCode) {
                        this.$message({
                            showClose: true,
                            message: "请填写验证码",
                            type: "error",
                        });
                        this.loading = false;
                        return;
                    }
                    if (this.loginForm.validCode.toLowerCase() !== this.validCode.toLowerCase()) {
                        this.$message({
                            showClose: true,
                            message: "验证码错误",
                            type: "error",
                        });
                        this.loading = false;
                        return;
                    }

                    request.post("/user/login", this.loginForm).then(res => {
                        this.loading = false;
                        if(res.code === '0'){
                            this.$message({
                                showClose: true,
                                message: "登录成功",
                                type: "success"
                            });
                            // 跳转到首页
                            sessionStorage.setItem("user", JSON.stringify(res.data))
                            sessionStorage.setItem("userMenuList", JSON.stringify(res.data.menuList))
                            setRoutes();
                            this.$router.push("/showView");
                        } else {
                            this.$message({
                                showClose: true,
                                message: res.msg,
                                type: "error"
                            });
                        }
                    }).catch(() => {
                        this.loading = false;
                    });
                } else {
                    console.error('登录失败: 表单校验失败');
                    return false;
                }
            });
        }
    }
};
</script>

<style scoped>
.login-container {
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

.login-form {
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

.code-container {
  display: flex;
  align-items: center;
  gap: 15px;
}

.code-input {
  flex: 1;
}

.code-image {
  height: 50px;
  border-radius: 8px;
  overflow: hidden;
}

.login-button {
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

.login-button:hover {
  transform: translateY(-2px);
  box-shadow: 0 5px 15px rgba(56, 128, 255, 0.3);
}

.form-footer {
  margin-top: 20px;
  text-align: center;
  font-size: 14px;
  color: #666;
}

.register-link {
  color: #3880FF;
  cursor: pointer;
  font-weight: 500;
  margin-left: 5px;
  transition: all 0.3s;
}

.register-link:hover {
  text-decoration: underline;
}
</style>