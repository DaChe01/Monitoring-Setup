# Monitoring Setup

This project sets up Prometheus, Grafana, and Node Exporter using Docker and Ansible.

## Project Structure

```
monitoring/
├── dockerfiles/
│   ├── prometheus.Dockerfile
│   ├── grafana.Dockerfile
│   └── node_exporter.Dockerfile
└── monitoring-ansible/
    ├── ansible.cfg
    ├── inventory.ini
    ├── site.yml
    ├── vars/
    │   └── all.yml
    ├── prometheus.yml
    ├── grafana-datasources.yml
    └── grafana-dashboards.yml
```

## Steps

1. **Build Docker images**

Navigate to the `dockerfiles/` directory and build the images:

```bash
cd monitoring/dockerfiles/
docker build -t local_prometheus:2.49.0 -f prometheus.Dockerfile .
docker build -t local_grafana:10.0.0 -f grafana.Dockerfile .
docker build -t local_node_exporter:1.6.1 -f node_exporter.Dockerfile .
```

2. **Run Ansible playbook**

Go to `monitoring-ansible/` and execute the playbook to start all containers:

```bash
cd ../monitoring-ansible/
ansible-playbook site.yml
```

3. **Verify**

* Prometheus: [http://localhost:9090](http://localhost:9090)
* Grafana: [http://localhost:3000](http://localhost:3000) (default user: admin, password: admin)
* Node Exporter: [http://localhost:9100](http://localhost:9100)

4. **Add new nodes**

To monitor additional nodes with Prometheus, update the `prometheus.yml` scrape_configs section and restart the Prometheus container.
