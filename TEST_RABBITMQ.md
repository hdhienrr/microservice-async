# Test RabbitMQ Implementation

## Quick Test Guide

### ✅ Test 1: Verify RabbitMQ is Running

```bash
docker ps | grep rabbitmq
```

Expected: Container `rabbitmq` status `Up (healthy)`

---

### ✅ Test 2: Access RabbitMQ Management UI

Open browser: `http://localhost:15672`
- Username: `guest`
- Password: `guest`

Expected: Dashboard shows RabbitMQ overview

---

### ✅ Test 3: Start Product Service Consumer

**Terminal 1** - Run consumer:
```bash
cd "C:\Users\ASUS\Documents\TELKOM\Semester 4\Integrasi Aplikasi Enterprice\tugas apotek uts\produk\obat-obatan\obat-obatan"
docker exec -it obat-app php artisan rabbitmq:consume-stock --loop --interval=5
```

Expected output:
```
Starting RabbitMQ Stock Update Consumer...
Queue: stock_update_queue
Running in loop mode with 5s interval. Press Ctrl+C to stop.
No messages in queue.
```

**Keep this terminal open!**

---

### ✅ Test 4: Create Order via UI

**Terminal 2** - Monitor logs (optional):
```bash
docker logs -f orderservice-app
```

**In Browser:**
1. Open `http://localhost:8003`
2. Login dengan akun Anda
3. Go to **Obat** page (`http://localhost:8003/obat`)
4. Click **Pesan** on any product
5. Fill quantity and submit

Expected:
- ✅ Order berhasil created
- ✅ Message published to RabbitMQ

---

### ✅ Test 5: Verify Message Processing

**Back to Terminal 1** (Consumer), you should see:

```
Processed 1 message(s):
✓ Product 1: Stock updated (new stock: 48)
```

**In RabbitMQ UI** (`http://localhost:15672`):
1. Go to **Queues** tab
2. Click `stock_update_queue`
3. Check **Message stats** - should show messages published and consumed

---

### ✅ Test 6: Verify Stock Decreased

**In Browser:**
1. Go back to **Obat** page
2. Check the product you ordered
3. Stock should be decreased by the quantity you ordered

---

## Troubleshooting

### Consumer shows "No messages in queue"

1. Make sure you created an order first
2. Check Order Service logs:
```bash
docker logs orderservice-app | tail -50
```

Look for:
- `Failed to publish stock update message to RabbitMQ` - RabbitMQ connection issue
- No log message - order created successfully but maybe consumer already consumed it

### Consumer fails to connect to RabbitMQ

Check connectivity from Product Service container:
```bash
docker exec obat-app curl -s http://host.docker.internal:15672/api/overview -u guest:guest
```

Should return JSON with RabbitMQ info.

### Order fails to create

Check Order Service logs for errors in `RabbitMQPublisher`:
```bash
docker logs orderservice-app 2>&1 | grep -i rabbit
```

---

## Manual Test (Direct API Call)

If you want to test RabbitMQ publish/consume manually:

**Publish message:**
```bash
curl -X POST http://localhost:15672/api/exchanges/%2F/amq.default/publish \
  -u guest:guest \
  -H "Content-Type: application/json" \
  -d '{
    "properties": {"delivery_mode": 2},
    "routing_key": "stock_update_queue",
    "payload": "{\"action\":\"decrease_stock\",\"product_id\":1,\"quantity\":2,\"order_id\":999,\"timestamp\":\"2026-05-11T00:00:00Z\"}",
    "payload_encoding": "string"
  }'
```

Expected response: `{"routed":true}`

**Check queue:**
```bash
curl http://localhost:15672/api/queues/%2F/stock_update_queue -u guest:guest
```

Should show message count increased.
