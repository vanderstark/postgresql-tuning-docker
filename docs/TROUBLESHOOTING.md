# TROUBLESHOOTING.md — Docker PostgreSQL Errors

## ❌ Error: "docker: command not found"

**Solusi:** Install Docker di [INSTALLATION.md](./INSTALLATION.md)

---

## ❌ Error: Container unhealthy

**Solusi:**
```bash
docker-compose logs postgres

# Check jika port 5432 in use
sudo lsof -i :5432

# Change port di docker-compose.yml
# ports:
#   - "5433:5432"
```

---

## ❌ Error: "connection refused"

**Solusi:**
```bash
# Wait PostgreSQL startup
sleep 30
docker-compose ps

# Verify
docker exec -it postgres-tuned pg_isready -U postgres

# Retry connect
psql -h 127.0.0.1 -U postgres -W
```

---

## ❌ Error: Password salah

**Solusi:**
```bash
# Check password di docker-compose.yml
grep POSTGRES_PASSWORD docker-compose.yml

# Default: postgres_password_change_me
```

---

## ❌ Config tidak ter-apply

**Solusi:**
```bash
# Check config mounted
docker exec -it postgres-tuned cat /var/lib/postgresql/data/postgresql.conf | grep shared_buffers

# Restart
docker-compose restart
```

---

## 🔄 Reset Everything

```bash
docker-compose down -v
docker-compose up -d
```

---

Cek logs: `docker-compose logs postgres` 🔧