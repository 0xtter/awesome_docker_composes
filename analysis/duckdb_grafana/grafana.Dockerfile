FROM grafana/grafana:latest-ubuntu

USER root

ARG PLUGIN_VERSION=0.4.5

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl unzip \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /var/lib/grafana/plugins/motherduck-duckdb-datasource \
    && curl -fsSL \
      "https://github.com/motherduckdb/grafana-duckdb-datasource/releases/download/v${PLUGIN_VERSION}/motherduck-duckdb-datasource-${PLUGIN_VERSION}.zip" \
      -o /tmp/duckdb-plugin.zip \
    && unzip -q /tmp/duckdb-plugin.zip \
      -d /var/lib/grafana/plugins/motherduck-duckdb-datasource \
    && rm /tmp/duckdb-plugin.zip \
    && chown -R 472:472 /var/lib/grafana/plugins

USER 472