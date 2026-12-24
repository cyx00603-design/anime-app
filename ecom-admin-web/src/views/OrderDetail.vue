<script setup lang="ts">
import { onMounted, ref } from 'vue'
import { apiChangeOrderStatus, apiCreateShipment, apiOrderDetail, apiPrintPdf, apiConfirmShip } from '../api'

const props = defineProps<{ id: string }>()
const detail = ref<any>(null)

const carrier = ref('SF')
const waybillNo = ref('')

const load = async () => {
  const { data } = await apiOrderDetail(Number(props.id))
  detail.value = data
}

const createShip = async () => {
  const { data } = await apiCreateShipment(detail.value.id, carrier.value, waybillNo.value || undefined)
  alert('shipmentId=' + data.id)
  await load()
}

const printPdf = async (shipmentId: number) => {
  const { data } = await apiPrintPdf(shipmentId)
  alert(data)
  await load()
}

const confirmShip = async (shipmentId: number) => {
  const { data } = await apiConfirmShip(shipmentId)
  alert(data)
  await load()
}

const setStatus = async (to: string) => {
  await apiChangeOrderStatus(detail.value.id, to)
  await load()
}

onMounted(load)
</script>

<template>
  <el-card v-if="detail">
    <div style="display:flex; justify-content:space-between; align-items:center">
      <h3>订单详情 #{{ detail.id }}</h3>
      <div>
        <el-button @click="setStatus('PAID')">置为PAID</el-button>
        <el-button @click="setStatus('SHIPPED')">置为SHIPPED</el-button>
        <el-button @click="setStatus('COMPLETED')">置为COMPLETED</el-button>
        <el-button @click="setStatus('CLOSED')">关闭</el-button>
      </div>
    </div>

    <el-descriptions :column="2" border style="margin-top: 12px">
      <el-descriptions-item label="平台">{{ detail.pl