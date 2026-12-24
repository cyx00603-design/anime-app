<script setup lang="ts">
import { onMounted, ref } from 'vue'
import { http } from '../api/http'

const list = ref<any[]>([])

const load = async () => {
  const { data } = await http.get('/api/audit/list')
  list.value = data
}

onMounted(load)
</script>

<template>
  <el-card>
    <h3>审计日志</h3>
    <el-table :data="list" style="width: 100%">
      <el-table-column prop="id" label="ID" width="80" />
      <el-table-column prop="username" label="用户" width="120" />
      <el-table-column prop="action" label="动作" width="180" />
      <el-table-column prop="method" label="方法" width="90" />
      <el-table-column prop="path" label="路径" width="220" />
      <el-table-column prop="ip" label="IP" width="140" />
      <el-table-column prop="success" label="成功" width="90" />
      <el-table-column prop="createdAt" label="时间" width="200" />
    </el-table>
  </el-card>
</template>