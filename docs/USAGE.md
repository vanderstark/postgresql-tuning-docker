# USAGE.md — Menjalankan PostgreSQL Docker

## ✅ Start Container

```bash
docker-compose up -d
```

Wait ~20s untuk PostgreSQL startup.

---

## 🔌 Connect ke PostgreSQL

### Dari Host

```bash
psql -h 127.0.0.1 -U postgres -W
# Password: postgres_password_change_me
```

### Via Docker Exec

```bash
docker exec -it postgres-tuned psql -U postgres -d test_db
```

---

## 📊 Verify Tuning

```bash
# Check shared_buffers
psql -h 127.0.0.1 -U postgres -c "SHOW shared_buffers;"

# Check work_mem
psql -h 127.0.0.1 -U postgres -c "SHOW work_mem;"

# Check max_connections
psql -h 127.0.0.1 -U postgres -c "SHOW max_connections;"
```

---

## 📋 Useful Commands

```bash
# Check status
docker-compose ps

# View logs
docker-compose logs -f postgres

# Stop container
docker-compose down

# Remove volume (DELETE DATA!)
docker-compose down -v

# Restart
docker-compose restart

# Shell into container
docker exec -it postgres-tuned bash
```

---

## 🔄 Persist Data

Data tersimpan di Docker volume `pg_data`. Survive container restart.

---

Lihat [TROUBLESHOOTING.md](./TROUBLESHOOTING.md). 🙏