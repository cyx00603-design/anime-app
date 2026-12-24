<script setup lang="ts">
import { ref } from 'vue'
import { apiAuthUrl } from '../api'

const platform = ref('taobao')
const state = ref('state_' + Date.now())
const url = ref('')

const gen = async () => {
  const { data } = await apiAuthUrl(platform.value, state.value)
  url.value = data
}
</script>

<template>
  <el-card>
    <div style="display:flex; gap:12px; align-items:center">
      <el-select v-model="platform" style="width: 200px">
        <el-option label="淘宝" value="taobao" />
        <el-option label="1688" value="alibaba" />
        <el-option label="拼多多" value="pdd" />
        <el-option label="闲鱼(手动)" value="xianyu" />
      </el-select>
      <el-input v-model="state" style="width: 260px" />
      <el-button type="primary" @click="gen">生成授权链接</el-button>
    </div>

    <div v-if="url" style="margin-top: 16px">
      <el-alert type="success" :closable="false" show-icon title="复制下面链接到浏览器打开进行授权" />
      <el-input v-model="url" type="textarea" :rows="3" style="margin-top: 12px" />
    </div>
  </el-card>
</template>