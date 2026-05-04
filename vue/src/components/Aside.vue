<script setup>
import '../assets/iconfont.css';
</script>

<template>
  <div class="sidebar-menu">
    <el-menu
      class="el-menu-vertical"
      default-active="dashboard"
      router
      background-color="white"
      text-color="#5C5C5C">
      
      <div v-for="item in userMenuList" :key="item.id" class="menu-item-wrapper">
        <!-- Top level menu items without children -->
        <template v-if="item.path && !item.pid">
          <el-menu-item :index="item.path" class="menu-item">
            <i :class="item.icon" class="menu-icon"></i>
            <span slot="title">{{ item.name }}</span>
          </el-menu-item>
        </template>
        
        <!-- Submenu with children -->
        <template v-else-if="!item.path">
          <el-submenu :index="item.id + ''" class="submenu-item">
            <template slot="title">
              <i :class="item.icon" class="menu-icon"></i>
              <span>{{ item.name }}</span>
            </template>
            
            <el-menu-item 
              v-for="subItem in item.children" 
              :key="subItem.id"
              :index="subItem.path" 
              class="submenu-child">
              <i :class="subItem.icon" class="menu-icon"></i>
              <span>{{ subItem.name }}</span>
            </el-menu-item>
          </el-submenu>
        </template>
      </div>
    </el-menu>
  </div>
</template>

<script>
import {setRoutes} from "@/router";
import Request from '../utils/request.js'

export default {
  name: 'Aside',
  created() {
    let userMenuListStr = sessionStorage.getItem("userMenuList")
    this.userMenuList = userMenuListStr ? JSON.parse(userMenuListStr) : [];
    this.userInfo = sessionStorage.getItem("user") ? JSON.parse(sessionStorage.getItem("user")) : {};
  },
  data() {
    return {
      userMenuList: [
        {
          name: 'Dashboard',
          path: 'dashboard',
          icon: 'el-icon-menu'
        },
        {
          name: 'Reports',
          path: 'reports',
          icon: 'el-icon-document',
          children: [
            {
              name: 'Report 1',
              path: 'report1',
              icon: 'el-icon-document'
            },
            {
              name: 'Report 2',
              path: 'report2',
              icon: 'el-icon-document'
            }
          ]
        },
      ],
      user: {},
      path: this.$route.path
    }
  },
  methods: {
    refreshMenu() {
      Request.get("/menu/getMenuTree/"+this.userInfo.id).then(response => {
        if (response.code === '0') {
          sessionStorage.setItem("userMenuList", JSON.stringify(response.data))
          setRoutes();
        } else {
          this.$message({
            type: 'error',
            message: response.msg
          })
        }
      })
    }
  }
}
</script>

<style scoped>
.sidebar-menu {
  height: 100%;
  overflow-y: auto;
  overflow-x: hidden;
  box-sizing: border-box;
}

.sidebar-menu::-webkit-scrollbar {
  width: 5px;
}

.sidebar-menu::-webkit-scrollbar-thumb {
  background-color: rgba(0, 0, 0, 0.1);
  border-radius: 10px;
}

.el-menu-vertical {
  border-right: none;
  height: 100%;
  width: 100%;
}

.menu-item-wrapper {
  margin: 5px 0;
  width: 100%;
}

.menu-icon {
  margin-right: 10px;
  font-size: 18px;
  width: 24px;
  text-align: center;
  transition: all 0.3s;
  flex-shrink: 0;
}

.menu-item {
  height: 50px !important;
  line-height: 50px !important;
  border-radius: 6px;
  margin: 0 10px;
  padding: 0 10px !important;
  font-size: 14px;
  transition: all 0.3s ease;
  width: calc(100% - 20px) !important;
  box-sizing: border-box;
  overflow: hidden;
  white-space: nowrap;
  text-overflow: ellipsis;
}

.menu-item span {
  display: inline-block;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.menu-item:hover {
  background-color: rgba(23, 114, 180, 0.1) !important;
  color: #1772B4;
}

.menu-item:hover .menu-icon {
  transform: scale(1.1);
}

.menu-item.is-active {
  background-color: #E4F1F5 !important;
  color: #1772B4;
  border-right: 4px solid #1772B4;
}

.el-submenu ::v-deep .el-submenu__title {
  height: 50px !important;
  line-height: 50px !important;
  border-radius: 6px;
  margin: 0 10px;
  padding: 0 10px !important;
  font-size: 14px;
  transition: all 0.3s ease;
  width: calc(100% - 20px) !important;
  box-sizing: border-box;
  overflow: hidden;
  white-space: nowrap;
  text-overflow: ellipsis;
}

.el-submenu ::v-deep .el-submenu__title:hover {
  background-color: rgba(23, 114, 180, 0.1) !important;
  color: #1772B4;
}

.el-submenu ::v-deep .el-submenu__title:hover .menu-icon {
  transform: scale(1.1);
}

.el-submenu ::v-deep .el-menu {
  background-color: transparent !important;
  padding: 0 !important;
  width: 100%;
}

.submenu-child {
  height: 45px !important;
  line-height: 45px !important;
  border-radius: 6px;
  margin: 5px 10px 5px 20px !important;
  padding: 0 10px !important;
  font-size: 13px;
  transition: all 0.3s ease;
  width: calc(100% - 30px) !important;
  box-sizing: border-box;
  overflow: hidden;
  white-space: nowrap;
  text-overflow: ellipsis;
}

.submenu-child:hover {
  background-color: rgba(23, 114, 180, 0.1) !important;
  color: #1772B4;
}

.submenu-child.is-active {
  background-color: #E4F1F5 !important;
  color: #1772B4;
  border-right: 4px solid #1772B4;
}

/* Animation for submenu expansion */
.el-menu-item-group ::v-deep .el-menu-item-group__title {
  padding: 0;
}

.el-submenu ::v-deep .el-submenu__icon-arrow {
  transition: transform 0.3s;
  position: absolute;
  right: 10px;
}

.el-submenu.is-opened ::v-deep .el-submenu__icon-arrow {
  transform: rotateZ(180deg);
}
</style>