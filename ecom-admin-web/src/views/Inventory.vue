<script setup lang="ts">
import { ref } from 'vue'
import { apiReserveStock, apiReleaseStock } from '../api'

const skuCode = ref('SKU001')
const qty = ref(1)
const result = ref('')

const reserve = async () => {
  const { data } = await apiReserveStock(skuCode.value, qty.value)
  result.value = data
}

const release = async () => {
  const { data } = await apiReleaseStock(skuCode.value, qty.value)
  result.value = data
}
</script>

<template>
  <el-card>
    <div style="display:flex; gap:12px; align-items:center">
      <el-input v-model="skuCode" style="width: 220px" placeholder="SKU" />
      <el-input-number v-model="qty" :min="1" />
      <el-button type="primary" @click="reserve">预占</el-button>
      <el-button type="warning" @click="release">释放</el-button>
    </div>

    <div v-if="result" style="margin-top: 12px">
      <el-alert type="info" :closable="false" show-icon :title="String(result)" />
    </div>
  </el-card>
</template>