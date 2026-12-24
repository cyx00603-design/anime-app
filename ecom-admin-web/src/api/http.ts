import axios from 'axios'

const baseURL = 'http://110.42.218.182'

export const http = axios.create({
  baseURL,
  timeout: 20000
})

http.interceptors.request.use((config) => {
  const token = localStorage.getItem('token')
  if (token) {
    config.headers = config.headers || {}
    config.headers['Authorization'] = `Bearer ${token}`
  }
  return config
})