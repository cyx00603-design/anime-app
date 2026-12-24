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
      <el-descriptions-item label="平台">{{ detail.platform }}</el-descriptions-item>
      <el-descriptions-item label="店铺">{{ detail.shopId }}</el-descriptions-item>
      <el-descriptions-item label="平台订单号">{{ detail.platformOrderId }}</el-descriptions-item>
      <el-descriptions-item label="状态">{{ detail.status }}</el-descriptions-item>
      <el-descriptions-item label="买家">{{ detail.buyerNick }}</el-descriptions-item>
      <el-descriptions-item label="金额">{{ detail.payAmount }}</el-descriptions-item>
      <el-descriptions-item label="收件人">{{ detail.receiverName }}</el-descriptions-item>
      <el-descriptions-item label="电话">{{ detail.receiverPhone }}</el-descriptions-item>
      <el-descriptions-item label="地址" :span="2">{{ detail.receiverAddr }}</el-descriptions-item>
    </el-descriptions>

    <h4 style="margin-top: 16px">商品明细</h4>
    <el-table :data="detail.items" style="width: 100%">
      <el-table-column prop="skuCode" label="SKU" />
      <el-table-column prop="qty" label="数量" width="120" />
      <el-table-column prop="price" label="单价" width="120" />
    </el-table>

    <h4 style="margin-top: 16px">发货</h4>
    <div style="display:flex; gap:12px; align-items:center; margin-bottom: 12px">
      <el-select v-model="carrier" style="width: 160px">
        <el-option label="顺丰" value="SF" />
        <el-option label="中通" value="ZTO" />
        <el-option label="圆通" value="YTO" />
        <el-option label="申通" value="STO" />
        <el-option label="韵达" value="YD" />
        <el-option label="极兔" value="JT" />
      </el-select>
      <el-input v-model="waybillNo" placeholder="手动填单号（可空）" style="width: 260px" />
      <el-button type="primary" @click="createShip">创建发货单</el-button>
    </div>

    <el-table :data="detail.shipments" style="width: 100%">
      <el-table-column prop="id" label="发货ID" width="90" />
      <el-table-column prop="carrier" label="快递" width="90" />
      <el-table-column prop="waybillNo" label="单号" width="160" />
      <el-table-column prop="status" label="状态" width="110" />
      <el-table-column label="操作" width="220">
        <template #default="scope">
          <el-button size="small" @click="printPdf(scope.row.id)">生成PDF</el-button>
          <el-button size="small" type="success" @click="confirmShip(scope.row.id)">标记发货</el-button>
        </template>
      </el-table-column>
    </el-table>
  </el-card>
</template>