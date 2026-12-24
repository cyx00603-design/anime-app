<script setup lang="ts">
import { ref } from 'vue'
import { apiUpsertAftersale } from '../api'

const form = ref({
  platform: 'xianyu',
  shopId: 'manual',
  platformAftersaleId: '',
  platformOrderId: '',
  type: 'refund',
  status: 'applied',
  reason: '',
  rawJson: '{}'
})

const save = async () => {
  await apiUpsertAftersale(form.value)
  alert('saved')
}
</script>

<template>
  <el-card>
    <el-form label-width="120px" style="max-width: 720px">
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
      <el-form-item label="售后单号">
        <el-input v-model="form.platformAftersaleId" />
      </el-form-item>
      <el-form-item label="平台订单号">
        <el-input v-model="form.platformOrderId" />
      </el-form-item>
      <el-form-item label="类型">
        <el-select v-model="form.type">
          <el-option label="退款" value="refund" />
          <el-option label="退货" value="return" />
          <el-option label="换货" value="exchange" />
        </el-select>
      </el-form-item>
      <el-form-item label="状态">
        <el-input v-model="form.status" />
      </el-form-item>
      <el-form-item label="原因">
        <el-input v-model="form.reason" type="textarea" :rows="3" />
      </el-form-item>
      <el-button type="primary" @click="save">保存</el-button>
    </el-form>
  </el-card>
</template>