<template>
  <el-dropdown class="user-avatar-dropdown" @command="handleCommand">
    <div class="user-info">
      <div class="avatar-container">
        <span class="avatar-text">{{ userInitial }}</span>
      </div>
      <div class="user-details">
        <span class="username">{{ userInfo.username }}</span>
        <i class="el-icon-arrow-down"></i>
      </div>
    </div>
    <el-dropdown-menu slot="dropdown" class="user-dropdown-menu">
      <el-dropdown-item command="userCenter">
        <i class="el-icon-user-solid"></i>
        <span>个人中心</span>
      </el-dropdown-item>
 
      <el-dropdown-item  command="loginOut">
        <i class="el-icon-switch-button"></i>
        <span>退出登录</span>
      </el-dropdown-item>
    </el-dropdown-menu>
  </el-dropdown>
</template>

<script>
export default {
  inject: ['userInfo'],
  name: 'UserAvatar',
  computed: {
    userInitial() {
      return this.userInfo && this.userInfo.username ? this.userInfo.username.charAt(0).toUpperCase() : 'U';
    }
  },
  methods: {
    handleCommand(command) {
      if (command === 'userCenter') {
        this.$router.push({ path: '/personInfo' });
      } else if (command === 'loginOut') {
        this.loginOut();
      }
    },
    loginOut() {
      this.$confirm('确定注销并退出系统吗？', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }).then(() => {
        sessionStorage.removeItem("user");
        this.$router.push({ path: '/login'});
      });
    }
  }
}
</script>

<style lang="less" scoped>
.user-avatar-dropdown {
  cursor: pointer;
}

.user-info {
  display: flex;
  align-items: center;
  padding: 0 8px;
  border-radius: 24px;
  transition: all 0.3s ease;
  min-width: 110px;
  
  &:hover {
    background-color: rgba(0, 0, 0, 0.04);
  }
}

.avatar-container {
  width: 36px;
  height: 36px;
  border-radius: 50%;
  background-color: #1772B4;
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 600;
  font-size: 16px;
  flex-shrink: 0;
}

.user-details {
  display: flex;
  align-items: center;
  margin-left: 8px;
  flex: 1;
  min-width: 0; /* Allows text to truncate */
  
  .username {
    font-size: 14px;
    color: #333333;
    font-weight: 500;
    margin-right: 4px;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
    max-width: 100px;
  }
  
  .el-icon-arrow-down {
    font-size: 12px;
    color: #909399;
    transition: transform 0.3s;
    flex-shrink: 0;
    margin-left: auto;
  }
}

:deep(.el-dropdown-menu__item) {
  display: flex;
  align-items: center;
  padding: 10px 20px;
  
  i {
    margin-right: 10px;
    font-size: 16px;
  }
}

.user-dropdown-menu {
  margin-top: 5px;
}

/* For smaller screens */
@media (max-width: 768px) {
  .user-info {
    min-width: auto;
  }
  
  .user-details .username {
    max-width: 70px;
  }
}
</style>