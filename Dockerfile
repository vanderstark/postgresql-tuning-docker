FROM postgres:16

# PostgreSQL 16 with tuned configuration
# Auto-detects container resources at runtime

# Copy custom config (will be mounted at runtime)
COPY config/postgresql.conf /etc/postgresql/tuning.conf
COPY scripts/pg_tune.sh /docker-entrypoint-initdb.d/00-pg_tune.sh
RUN chmod +x /docker-entrypoint-initdb.d/00-pg_tune.sh

# Health check
HEALTHCHECK --interval=10s --timeout=5s --start-period=20s --retries=3 \
    CMD pg_isready -U postgres || exit 1

EXPOSE 5432

CMD ["postgres"]