<template>
  <div class="app-wrapper">
    <div class="side-container">
      <div class="logo-wrapper">
        <img :src="logoUrl" class="logo-image">
        <span class="system-title">实验室预约管理系统</span>
      </div>
      <SideMenu ref="sideMenu" />
    </div>
    <div class="main-container">
      <div class="main-header">
        <HeaderBar />
      </div>
      <div class="main-content">
        <el-scrollbar wrap-class="scrollbar">
          <div class="content-wrapper">
            <router-view @update:user="updateUser" />
          </div>
        </el-scrollbar>
      </div>
    </div>
  </div>
</template>

<script>
import HeaderBar from '../components/Header.vue'
import SideMenu from '../components/Aside.vue'
import Logo from '../assets/logo.svg'

export default {
  name: 'Layout',
  data() {
    return {
      userInfo: JSON.parse(sessionStorage.getItem("user") || "{}"),
      logoUrl: Logo
    };
  },
  created() {


  },
  provide() {
    return {
      userInfo: this.userInfo,
    };
  },
  components: { HeaderBar, SideMenu },
  computed: {

  },
  methods: {
    updateUser(user) {
      this.userInfo = user;
      this.$refs.sideMenu.refreshMenu();
    }

  }
}
</script>

<style lang="less">
@import "../assets/less/scroller-bar";

:root {
  --primary-color: #1772B4;
  --sidebar-bg: #ffffff;
  --sidebar-width: 240px;
  --header-height: 64px;
  --content-bg: #f5f7fa;
  --card-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
}

.app-wrapper {
  width: 100%;
  height: 100vh;
  overflow: hidden;
  display: flex;
  background-color: var(--content-bg);

  .side-container {
    width: var(--sidebar-width);
    height: 100%;
    background-color: var(--sidebar-bg);
    box-shadow: var(--card-shadow);
    z-index: 1000;
    transition: width 0.3s;
    display: flex;
    flex-direction: column;
    overflow: hidden;
    
    .logo-wrapper {
      height: var(--header-height);
      display: flex;
      align-items: center;
      padding: 0 20px;
      border-bottom: 1px solid rgba(0, 0, 0, 0.05);
      
      .logo-image {
        width: 40px;
        height: 40px;
        object-fit: contain;
        flex-shrink: 0;
      }
      
      .system-title {
        margin-left: 12px;
        font-size: 16px;
        font-weight: 600;
        color: #333;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
      }
    }
  }

  .main-container {
    flex: 1;
    height: 100vh;
    display: flex;
    flex-direction: column;
    overflow: hidden;
    
    .main-header {
      height: var(--header-height);
      min-height: var(--header-height);
      background-color: #fff;
      box-shadow: 0 1px 4px rgba(0, 0, 0, 0.05);
      z-index: 999;
    }
    
    .main-content {
      flex: 1;
      padding: 16px;
      overflow: hidden;
      
      .el-scrollbar {
        height: calc(100vh - var(--header-height) - 32px);
        .scroll-bar;
        
        .scrollbar {
          height: 100%;
          overflow-x: hidden;
          overflow-y: auto;
        }
      }
      
      .content-wrapper {
        padding: 16px;
        background-color: #fff;
        border-radius: 8px;
        box-shadow: var(--card-shadow);
        min-height: calc(100vh - var(--header-height) - 64px);
        height: auto;
        width: 100%;
        box-sizing: border-box;
      }
    }
  }
}

:deep(.el-scrollbar__wrap) {
  overflow-x: hidden;
}

* {
  box-sizing: border-box;
}

@media screen and (max-width: 768px) {
  .app-wrapper {
    .side-container {
      width: 200px;
      
      .system-title {
        font-size: 14px;
      }
    }
  }
}
</style>