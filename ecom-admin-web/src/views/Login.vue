<script setup lang="ts">
import { ref } from 'vue'
import { http } from '../api/http'
import { useRouter } from 'vue-router'

const router = useRouter()
const username = ref('admin')
const password = ref('admin123')

const login = async () => {
  const { data } = await http.post('/api/auth/login', {
    username: username.value,
    password: password.value
  })
  localStorage.setItem('token', data.token)
  router.push('/')
}
</script>

<template>
  <el-card style="max-width: 420px; margin: 80px auto">
    <h3>登录</h3>
    <el-input v-model="username" placeholder="username" style="margin-bottom: 12px" />
    <el-input v-model="password" placeholder="password" type="password" style="margin-bottom: 12px" />
    <el-button type="primary" style="width: 100%" @click="login">登录</el-button>
  </el-card>
</template>