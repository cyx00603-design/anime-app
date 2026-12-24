import { createRouter, createWebHistory } from 'vue-router'
import Login from '../views/Login.vue'
import Dashboard from '../views/Dashboard.vue'
import ShopBind from '../views/ShopBind.vue'
import ShopSender from '../views/ShopSender.vue'
import XianyuImport from '../views/XianyuImport.vue'
import Orders from '../views/Orders.vue'
import OrderDetail from '../views/OrderDetail.vue'
import Aftersale from '../views/Aftersale.vue'
import Inventory from '../views/Inventory.vue'
import Audit from '../views/Audit.vue'

export const router = createRouter({
  history: createWebHistory(),
  routes: [
    { path: '/login', component: Login },
    { path: '/', component: Dashboard },
    { path: '/shop-bind', component: ShopBind },
    { path: '/shop-sender', component: ShopSender },
    { path: '/xianyu-import', component: XianyuImport },
    { path: '/orders', component: Orders },
    { path: '/orders/:id', component: OrderDetail, props: true },
    { path: '/aftersale', component: Aftersale },
    { path: '/inventory', component: Inventory },
    { path: '/audit', component: Audit }
  ]
})

router.beforeEach((to) => {
  const token = localStorage.getItem('token')
  if (to.path !== '/login' && !token) return '/login'
})