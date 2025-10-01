FROM alpine:3.18

ARG NODE_EXPORTER_VERSION=1.6.1
RUN apk add --no-cache curl tar

RUN curl -L https://github.com/prometheus/node_exporter/releases/download/v${NODE_EXPORTER_VERSION}/node_exporter-${NODE_EXPORTER_VERSION}.linux-amd64.tar.gz \
  | tar xz -C /tmp

RUN mv /tmp/node_exporter-${NODE_EXPORTER_VERSION}.linux-amd64/node_exporter /bin/

EXPOSE 9100
ENTRYPOINT ["/bin/node_exporter"]
