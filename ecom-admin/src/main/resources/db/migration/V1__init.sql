CREATE TABLE IF NOT EXISTS sys_user (
  id BIGSERIAL PRIMARY KEY,
  username VARCHAR(64) UNIQUE NOT NULL,
  password_hash VARCHAR(128) NOT NULL,
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS shop_auth (
  id BIGSERIAL PRIMARY KEY,
  platform VARCHAR(20) NOT NULL,
  shop_id VARCHAR(64) NOT NULL,
  shop_name VARCHAR(128),
  access_token TEXT,
  refresh_token TEXT,
  expires_at TIMESTAMP,
  raw_json JSONB,
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  UNIQUE(platform, shop_id)
);

CREATE TABLE IF NOT EXISTS product_spu (
  id BIGSERIAL PRIMARY KEY,
  spu_code VARCHAR(64) UNIQUE NOT NULL,
  title VARCHAR(255) NOT NULL,
  status VARCHAR(20) DEFAULT 'ON',
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS product_sku (
  id BIGSERIAL PRIMARY KEY,
  spu_code VARCHAR(64) NOT NULL,
  sku_code VARCHAR(64) UNIQUE NOT NULL,
  price NUMERIC(12,2) NOT NULL,
  stock INT NOT NULL DEFAULT 0,
  attrs JSONB,
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS platform_product_map (
  id BIGSERIAL PRIMARY KEY,
  platform VARCHAR(20) NOT NULL,
  shop_id VARCHAR(64) NOT NULL,
  sku_code VARCHAR(64) NOT NULL,
  platform_item_id VARCHAR(64) NOT NULL,
  platform_sku_id VARCHAR(64),
  extra JSONB,
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS orders (
  id BIGSERIAL PRIMARY KEY,
  platform VARCHAR(20) NOT NULL,
  shop_id VARCHAR(64) NOT NULL,
  platform_order_id VARCHAR(64) NOT NULL,
  status VARCHAR(32) NOT NULL,
  buyer_nick VARCHAR(128),
  receiver_name VARCHAR(64),
  receiver_phone VARCHAR(32),
  receiver_addr TEXT,
  pay_amount NUMERIC(12,2),
  raw_json JSONB,
  created_at TIMESTAMP DEFAULT now(),
  UNIQUE(platform, shop_id, platform_order_id)
);

CREATE TABLE IF NOT EXISTS order_items (
  id BIGSERIAL PRIMARY KEY,
  order_id BIGINT NOT NULL REFERENCES orders(id),
  sku_code VARCHAR(64),
  platform_item_id VARCHAR(64),
  platform_sku_id VARCHAR(64),
  qty INT NOT NULL,
  price NUMERIC(12,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS aftersale (
  id BIGSERIAL PRIMARY KEY,
  platform VARCHAR(20) NOT NULL,
  shop_id VARCHAR(64) NOT NULL,
  platform_aftersale_id VARCHAR(64) NOT NULL,
  platform_order_id VARCHAR(64) NOT NULL,
  type VARCHAR(32),
  status VARCHAR(32),
  reason TEXT,
  raw_json JSONB,
  created_at TIMESTAMP DEFAULT now(),
  UNIQUE(platform, shop_id, platform_aftersale_id)
);

CREATE TABLE IF NOT EXISTS carrier_direct_account (
  id BIGSERIAL PRIMARY KEY,
  carrier VARCHAR(32) NOT NULL,
  customer_code VARCHAR(128) NOT NULL,
  api_key VARCHAR(128),
  api_secret TEXT,
  check_word VARCHAR(128),
  sandbox BOOLEAN DEFAULT true,
  extra JSONB,
  created_at TIMESTAMP DEFAULT now(),
  UNIQUE(carrier, customer_code)
);

CREATE TABLE IF NOT EXISTS shipment (
  id BIGSERIAL PRIMARY KEY,
  order_id BIGINT NOT NULL REFERENCES orders(id),
  platform VARCHAR(20) NOT NULL,
  shop_id VARCHAR(64) NOT NULL,
  carrier VARCHAR(32) NOT NULL,
  waybill_no VARCHAR(64),
  status VARCHAR(32) NOT NULL,
  ship_time TIMESTAMP,
  raw_json JSONB,
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS waybill_file (
  id BIGSERIAL PRIMARY KEY,
  shipment_id BIGINT NOT NULL REFERENCES shipment(id),
  file_type VARCHAR(16) NOT NULL,
  file_path TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS ship_callback_log (
  id BIGSERIAL PRIMARY KEY,
  shipment_id BIGINT REFERENCES shipment(id),
  platform VARCHAR(20) NOT NULL,
  request_json JSONB,
  response_json JSONB,
  success BOOLEAN DEFAULT false,
  error TEXT,
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS shop_sender (
  id BIGSERIAL PRIMARY KEY,
  platform VARCHAR(20) NOT NULL,
  shop_id VARCHAR(64) NOT NULL,
  sender_name VARCHAR(64) NOT NULL,
  sender_phone VARCHAR(32) NOT NULL,
  sender_addr TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT now(),
  updated_at TIMESTAMP DEFAULT now(),
  UNIQUE(platform, shop_id)
);

CREATE TABLE IF NOT EXISTS audit_log (
  id BIGSERIAL PRIMARY KEY,
  username VARCHAR(64),
  action VARCHAR(128) NOT NULL,
  method VARCHAR(16),
  path VARCHAR(255),
  ip VARCHAR(64),
  device_id VARCHAR(128),
  request_json JSONB,
  response_json JSONB,
  success BOOLEAN DEFAULT true,
  error TEXT,
  created_at TIMESTAMP DEFAULT now()
);