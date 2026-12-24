<script setup lang="ts">
import { ref } from 'vue'
import { http } from '../api/http'
import { useRouter } from 'vue-router'

const router = useRouter()
const username = ref('admin')
const password = ref('admin123')
const err = ref('')

const login = async () => {
  err.value = ''
  try {
    const { data } = await http.post('/api/auth/login', {
      username: username.value,
      password: password.value
    })
    localStorage.setItem('token', data.token)
    router.push('/')
  } catch (e: any) {
    err.value = (e?.response?.status || 'ERR') + ' ' + (e?.message || String(e))
  }
}
</script>

<template>
  <el-card style="max-width: 420px; margin: 80px auto">
    <h3>登录</h3>
    <el-input v-model="username" placeholder="username" style="margin-bottom: 12px" />
    <el-input v-model="password" placeholder="password" type="password" style="margin-bottom: 12px" />
    <el-button type="primary" style="width: 100%" @click="login">登录</el-button>
    <div v-if="err" style="color: red; margin-top: 12px; word-break: break-all">{{ err }}</div>
  </el-card>
</template>