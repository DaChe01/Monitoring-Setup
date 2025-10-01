FROM alpine:3.18

ARG PROMETHEUS_VERSION=2.49.0
RUN apk add --no-cache curl tar iputils

# Download Prometheus
RUN curl -L https://github.com/prometheus/prometheus/releases/download/v${PROMETHEUS_VERSION}/prometheus-${PROMETHEUS_VERSION}.linux-amd64.tar.gz \
    | tar xz -C /tmp

RUN mv /tmp/prometheus-${PROMETHEUS_VERSION}.linux-amd64 /prometheus

WORKDIR /prometheus
EXPOSE 9090
ENTRYPOINT ["/prometheus/prometheus", "--config.file=/etc/prometheus/prometheus.yml"]
