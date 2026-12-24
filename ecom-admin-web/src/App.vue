<template>
  <el-container v-if="$route.path !== '/login'" style="height: 100vh">
    <el-aside width="180px" style="border-right: 1px solid #eee">
      <el-menu router>
        <el-menu-item index="/">Dashboard</el-menu-item>
        <el-menu-item index="/shop-bind">店铺绑定</el-menu-item>
        <el-menu-item index="/shop-sender">寄件人配置</el-menu-item>
        <el-menu-item index="/xianyu-import">闲鱼导入</el-menu-item>
        <el-menu-item index="/orders">订单列表</el-menu-item>
        <el-menu-item index="/aftersale">售后</el-menu-item>
        <el-menu-item index="/inventory">库存</el-menu-item>
        <el-menu-item index="/audit">审计日志</el-menu-item>
      </el-menu>
    </el-aside>
    <el-main>
      <router-view />
    </el-main>
  </el-container>
  <router-view v-else />
</template>