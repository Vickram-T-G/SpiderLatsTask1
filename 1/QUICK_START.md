# Quick Start Guide - Phase 1

## 🚀 Get Started in 5 Minutes

### Step 1: Setup Environment

```bash
cp env.example .env
# Edit .env with your APP_PORT (default: 3000 for Node.js, 5000 for Python)
```

### Step 2: Choose Your Dockerfile

- **Node.js**: Already configured (uses `Dockerfile`)
- **Python/Flask**: Edit `docker-compose.yml` line 13:
  ```yaml
  dockerfile: Dockerfile.python
  ```

### Step 3: Ensure Health Endpoint Exists

Your app must have a `/health` endpoint returning HTTP 200.

**Node.js/Express example:**

```javascript
app.get("/health", (req, res) => {
  res.status(200).json({ status: "ok" });
});
```

**Python/Flask example:**

```python
@app.route('/health')
def health():
    return {'status': 'ok'}, 200
```

### Step 4: Build and Run

```bash
# Option 1: Use helper script (Linux/Mac)
chmod +x build_and_up.sh
./build_and_up.sh

# Option 2: Manual commands
docker compose build
docker compose up -d
```

### Step 5: Verify

```bash
# Check status
docker compose ps

# Test application
curl -I http://localhost/

# Test health
curl http://localhost/health
```

### Step 6: View Logs

```bash
docker compose logs -f app
docker compose logs -f nginx
```

## 🛑 Stop Services

```bash
docker compose down
# Or use: ./down_and_clean.sh
```

## ❓ Troubleshooting

**Services won't start?**

```bash
docker compose logs app
docker compose logs nginx
```

**Health checks failing?**

- Ensure `/health` endpoint exists
- Check APP_PORT matches your app's port
- Verify app is listening on 0.0.0.0 (not 127.0.0.1)

**502 Bad Gateway?**

- Check if app container is healthy: `docker compose ps`
- Verify nginx can reach app: `docker compose exec nginx wget -O- http://app:3000/health`

## 📚 Full Documentation

See `README_PHASE1.md` for comprehensive documentation.
