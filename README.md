# PostgreSQL Tuning - Docker

**Pre-tuned PostgreSQL 16 Docker image untuk performa maksimal**

![Docker Badge](https://img.shields.io/badge/Docker-PostgreSQL%2016-blue) ![Postgres Badge](https://img.shields.io/badge/PostgreSQL-16-orange)

---

## 🚀 Quick Start

```bash
git clone https://github.com/vanderstark/postgresql-tuning-docker.git
cd postgresql-tuning-docker

docker-compose up -d
```

Output:
```
✅ Creating postgres-tuned ... done
✅ postgres-tuned is healthy
```

---

## 🔌 Connect to PostgreSQL

```bash
# Dari host
psql -h 127.0.0.1 -U postgres -W
# Password: postgres_password_change_me

# Via docker exec
docker exec -it postgres-tuned psql -U postgres -d test_db

# Check tuning
psql -U postgres -c "SHOW shared_buffers;"
```

---

## ✨ Fitur

- ✅ PostgreSQL 16 official image
- ✅ Memory settings sudah dioptimasi (256MB shared_buffers)
- ✅ Checkpoint tuning (15min interval)
- ✅ Parallel workers enabled
- ✅ Slow query logging (> 2000ms)
- ✅ Autovacuum optimized
- ✅ Volume persistence
- ✅ Healthcheck built-in

---

## 📊 Tuning Parameters

| Parameter | Nilai | Keterangan |
|-----------|-------|------------|
| `shared_buffers` | 256MB | 25% RAM (container-safe) |
| `work_mem` | 4MB | Per-operation |
| `maintenance_work_mem` | 64MB | Maintenance ops |
| `max_connections` | 200 | Container-safe |
| `max_parallel_workers` | 8 | Sesuai CPU cores |
| `checkpoint_timeout` | 15min | I/O optimization |
| `slow_query_log` | 2000ms | Monitor slow queries |

---

## 🔧 Customize

Edit `config/postgresql.conf`:

```conf
# Naikkan memory (jika container punya RAM besar)
shared_buffers = 512MB
effective_cache_size = 2GB
```

Restart:
```bash
docker-compose down
docker-compose up -d
```

---

## 📚 Documentation

- [INSTALLATION.md](./docs/INSTALLATION.md) — Setup Docker
- [USAGE.md](./docs/USAGE.md) — Run & manage
- [TROUBLESHOOTING.md](./docs/TROUBLESHOOTING.md) — Issues

---

## 🛑 Stop & Clean

```bash
docker-compose down           # Stop container
docker-compose down -v        # Stop + remove volume
docker image rm postgresql-tuning  # Remove image
```

---

**Ready! Ikuti [INSTALLATION.md](./docs/INSTALLATION.md).** 🐘

Good luck, Bos! 🙏
