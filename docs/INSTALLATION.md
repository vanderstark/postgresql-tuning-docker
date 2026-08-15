# INSTALLATION.md — Setup PostgreSQL Docker

## ✅ Prerequisites

```bash
docker --version
docker-compose --version
```

---

## 🚀 Installation

### Step 1: Install Docker

```bash
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
sudo usermod -aG docker $USER
newgrp docker
```

### Step 2: Clone Repository

```bash
git clone https://github.com/vanderstark/postgresql-tuning-docker.git
cd postgresql-tuning-docker
```

### Step 3: Build & Start

```bash
docker-compose up -d
```

### Step 4: Verify

```bash
docker-compose ps
# Should show: postgres-tuned ... Up (healthy)
```

---

Lanjut ke **[USAGE.md](./USAGE.md)**! 🐘
