# DuckDB + Grafana

Grafana pre-configured with the [MotherDuck DuckDB datasource plugin](https://github.com/motherduckdb/grafana-duckdb-datasource), reading directly from a local `.ddb` file. Fronted by Traefik.

## Setup

1. Copy the env file and fill in your own values:
   ```bash
   cp .env.example .env
   ```
   - `GF_SECURITY_ADMIN_USER` / `GF_SECURITY_ADMIN_PASSWORD`: Grafana admin login.
   - `QUACK_SERVER_TOKEN`, `GRAFANA_QUACK_TOKEN`, `OTHER_QUACK_TOKEN`: only needed if you connect this Grafana instance to a `quack_serve` DuckDB server (see `duckdb_quack_server`).

2. Put your DuckDB database file at `data/database.ddb` (this is the path mounted into the container and referenced by the datasource).

3. Build and start:
   ```bash
   docker compose up -d --build
   ```

## Access

- Grafana: `https://grafana.localhost` (via Traefik) or `http://localhost:3000` directly.
- Traefik dashboard: `http://localhost:8080`.

Log in with the admin credentials from your `.env`.

## Notes

- The Grafana image is built from `grafana.Dockerfile`, which downloads and installs the `motherduck-duckdb-datasource` plugin (unsigned, so it's explicitly allowed via `GF_PLUGINS_ALLOW_LOADING_UNSIGNED_PLUGINS`).
- The datasource, its provisioning, and a sample dashboard are auto-provisioned from `grafana/provisioning/` and `grafana/dashboards/`.
- The whole project folder is mounted into the container at `/host`, and `/usr/share/GeoIP` is mounted read-only for GeoIP-related DuckDB extensions.
