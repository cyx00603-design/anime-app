import { http } from './http'

export const apiAuthUrl = (platform: string, state: string) =>
  http.get(`/api/auth/url/${platform}`, { params: { state } })

export const apiUpsertShopSender = (data: any) =>
  http.post('/api/shop-sender/upsert', data)

export const apiGetShopSender = (platform: string, shopId: string) =>
  http.get('/api/shop-sender/get', { params: { platform, shopId } })

export const apiImportXianyuOrders = (file: File) => {
  const fd = new FormData()
  fd.append('file', file)
  return http.post('/api/xianyu/import/orders', fd, {
    headers: { 'Content-Type': 'multipart/form-data' }
  })
}

export const apiOrderList = (params: any) =>
  http.get('/api/orders/list', { params })

export const apiOrderDetail = (id: number) =>
  http.get(`/api/orders/${id}`)

export const apiChangeOrderStatus = (id: number, to: string) =>
  http.post(`/api/orders/${id}/status`, null, { params: { to } })

export const apiCreateShipment = (orderId: number, carrier: string, waybillNo?: string) =>
  http.post('/api/shipping/create', null, { params: { orderId, carrier, waybillNo } })

export const apiPrintPdf = (shipmentId: number) =>
  http.post('/api/shipping/print-pdf', null, { params: { shipmentId } })

export const apiConfirmShip = (shipmentId: number) =>
  http.post('/api/shipping/confirm', null, { params: { shipmentId } })

export const apiUpsertAftersale = (data: any) =>
  http.post('/api/aftersale/upsert', data)

export const apiReserveStock = (skuCode: string, qty: number) =>
  http.post('/api/inventory/reserve', null, { params: { skuCode, qty } })

export const apiReleaseStock = (skuCode: string, qty: number) =>
  http.post('/api/inventory/release', null, { params: { skuCode, qty } })