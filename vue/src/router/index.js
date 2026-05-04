import Vue from 'vue'
import VueRouter, { RouteConfig } from 'vue-router'
import home from '../layout/index.vue';


import ShowView from '@/views/showView.vue';
import Login from '@/views/Login.vue';
import LRLayout from '@/layout/LRLayout.vue';
import RegisterVue from '@/views/RegisterVue.vue';
import CompleteInfo from '@/views/CompleteInfo.vue';

import Menu from '@/views/Menu.vue';

Vue.use(VueRouter)

const routes = [

  {
    path: "/",
    name: "LRLayout",
    redirect: '/login',  
    component:LRLayout,
    children: [
      {
        path: "/login",
        name: "Login",
        component: Login,
      },
      {
        path: "/register",
        name: "Register",
        component: RegisterVue
      },
      {
        path: "/completeInfo",
        name: "CompleteInfo",
        component: CompleteInfo,
      },
 
    ]
  },
  {
    path: '/404',
    name: '404',
    component: () => import('../views/404.vue')
  },
];



const router = new VueRouter({
  mode: "history",
  base: process.env.BASE_URL,
  routes,
});
export const setRoutes = () => {
  const userMenuListStr = sessionStorage.getItem("userMenuList")
  if (userMenuListStr) {
    const currentRoutes = router.getRoutes().map(v => v.name)

    if (!currentRoutes.includes('Layout')) {
     
      const libRouter = {
        path: '/',
        name: 'home',
        component: home,
        redirect: '/showView',  //重定向到homeView
        children: [
          {
            path: "/showView",
            name: "homeView",
            component: ShowView,
            meta:{
              title:"首页"
            },
          },
          {
            path: '/menu',
            name: 'Menu',
            component: Menu,
            meta:{
              title:"菜单管理"
            },
          },
        ]
      }
      const menus = JSON.parse(userMenuListStr);
      menus.forEach((item) => {
        if (item.path) {
          const componentPath = `../views/${item.pagePath}.vue`;
          const itemMenu = {
            path: item.path.replace("/", ""),
            name: item.name,
            component: () => import(`../views/${item.pagePath}.vue`),
            meta:{
              title:item.name
            }
          };
          libRouter.children.push(itemMenu);
        } else if (item.children?.length) {
          item.children.forEach((item) => {
            if (item.path) {
              const itemMenu = {
                path: item.path.replace("/", ""),
                name: item.name,
                component: () => import(`../views/${item.pagePath}.vue`),
                meta:{
                  title:item.name
                }
              };
              libRouter.children.push(itemMenu);
            }
          });
        }
      });
      router.addRoute(libRouter)
   
    } else {


    }
  }

}
setRoutes()
router.onError((error) => {
  if (error.message.includes('Cannot find module')) {
    // 如果错误是因为找不到模块，跳转到404页面
    router.replace('/404');
  }
});
router.beforeEach((to, from, next) => {
  if (to.name) {
    localStorage.setItem('currentPathName', to.name);
  }
  // store.commit('setPath')
  const localMenus = sessionStorage.getItem("userMenuList");

  if (!to.matched.length) {
    if (localMenus) {
      next('/404')
    } else {
      ElementUI.Message({
        message: '请先登录',
        type: 'warning'
      });
      next('/login')
    }
  } else { }
  next();
})
const originalPush = VueRouter.prototype.push
   VueRouter.prototype.push = function push(location) {
   return originalPush.call(this, location).catch(err => err)
}

export default router;
