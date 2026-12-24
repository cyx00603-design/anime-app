<script setup lang="ts">
import { ref } from 'vue'
import { apiGetShopSender, apiUpsertShopSender } from '../api'

const form = ref({
  platform: 'xianyu',
  shopId: 'manual',
  senderName: '',
  senderPhone: '',
  senderAddr: ''
})

const save = async () => {
  await apiUpsertShopSender(form.value)
  alert('saved')
}
</script>

<template>
  <el-card>
    <el-form label-width="90px" style="max-width: 640px">
      <el-form-item label="平台">
        <el-select v-model="form.platform">
          <el-option label="闲鱼(手动)" value="xianyu" />
          <el-option label="淘宝" value="taobao" />
          <el-option label="1688" value="alibaba" />
          <el-option label="拼多多" value="pdd" />
        </el-select>
      </el-form-item>
      <el-form-item label="店铺ID">
        <el-input v-model="form.shopId" />
      </el-form-item>
      <el-form-item label="寄件人">
        <el-input v-model="form.senderName" />
      </el-form-item>
      <el-form-item label="电话">
        <el-input v-model="form.senderPhone" />
      </el-form-item>
      <el-form-item label="地址">
        <el-input v-model="form.senderAddr" type="textarea" :rows="3" />
      </el-form-item>
      <el-button type="primary" @click="save">保存</el-button>
    </el-form>
  </el-card>
</template>