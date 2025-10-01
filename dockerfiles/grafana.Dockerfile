FROM ubuntu:20.04

ARG GRAFANA_VERSION=10.0.0

# Install dependencies and clean up
RUN apt-get update && apt-get install -y curl tar && \
    rm -rf /var/lib/apt/lists/*

# Download and install Grafana
RUN curl -L https://dl.grafana.com/oss/release/grafana-${GRAFANA_VERSION}.linux-amd64.tar.gz \
    | tar xz -C /tmp && \
    mv /tmp/grafana-${GRAFANA_VERSION} /grafana

# Create a non-root user for security
RUN useradd -r -u 1001 grafana && \
    chown -R grafana:grafana /grafana

USER grafana

WORKDIR /grafana
EXPOSE 3000

# Use the new command format (avoids the deprecation warning)
ENTRYPOINT ["/grafana/bin/grafana", "server", "--homepath=/grafana"]