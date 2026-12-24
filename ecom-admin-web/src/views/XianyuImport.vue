<script setup lang="ts">
import { ref } from 'vue'
import { apiImportXianyuOrders } from '../api'

const file = ref<File | null>(null)
const result = ref('')

const onChange = (f: any) => {
  file.value = f.raw
}

const doImport = async () => {
  if (!file.value) return alert('请选择CSV文件')
  const { data } = await apiImportXianyuOrders(file.value)
  result.value = data
}
</script>

<template>
  <el-card>
    <el-upload :auto-upload="false" :limit="1" :on-change="onChange">
      <el-button type="primary">选择CSV</el-button>
    </el-upload>

    <div style="margin-top: 12px">
      <el-button type="success" @click="doImport">开始导入</el-button>
    </div>

    <div v-if="result" style="margin-top: 12px">
      <el-alert type="success" :closable="false" show-icon :title="String(result)" />
    </div>

    <div style="margin-top: 16px">
      <el-alert type="info" :closable="false" show-icon title="CSV列：platformOrderId,buyerNick,receiverName,receiverPhone,receiverAddr,payAmount,status,skuCode,qty,price" />
    </div>
  </el-card>
</template>