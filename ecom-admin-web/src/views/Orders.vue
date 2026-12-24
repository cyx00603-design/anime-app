<script setup lang="ts">
import { onMounted, ref } from 'vue'
import { apiOrderList } from '../api'
import { useRouter } from 'vue-router'

const router = useRouter()

const query = ref({ platform: '', shopId: '', status: '', page: 0, size: 20 })
const data = ref<any>({ content: [], totalElements: 0 })

const load = async () => {
  const { data: d } = await apiOrderList(query.value)
  data.value = d
}

const goDetail = (row: any) => {
  router.push(`/orders/${row.id}`)
}

onMounted(load)
</script>

<template>
  <el-card>
    <div style="display:flex; gap:12px; margin-bottom: 12px">
      <el-input v-model="query.platform" placeholder="platform" style="width: 160px" />
      <el-input v-model="query.shopId" placeholder="shopId" style="width: 160px" />
      <el-input v-model="query.status" placeholder="status" style="width: 160px" />
      <el-button type="primary" @click="load">查询</el-button>
    </div>

    <el-table :data="data.content" style="width: 100%">
      <el-table-column prop="id" label="ID" width="80" />
      <el-table-column prop="platform" label="平台" width="100" />
      <el-table-column prop="shopId" label="店铺" width="120" />
      <el-table-column prop="platformOrderId" label="平台订单号" width="180" />
      <el-table-column prop="status" label="状态" width="120" />
      <el-table-column prop="buyerNick" label="买家" width="140" />
      <el-table-column prop="payAmount" label="金额" width="120" />
      <el-table-column label="操作">
        <template #default="scope">
          <el-button size="small" @click="goDetail(scope.row)">详情</el-button>
        </template>
      </el-table-column>
    </el-table>
  </el-card>
</template>