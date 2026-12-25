# Recommended Grafana Dashboards for Cap09 MERN Stack
- **1860** — Node Exporter Full (EC2 / EKS worker CPU, memory, disk, network)
- **315** — Kubernetes Cluster Monitoring (pods, deployments, resource usage)
- **15757** — Kubernetes / Views / Global (modern namespace overview)
- Custom PromQL query for backend: `sum(rate(srinutechguru_cap09_http_requests_total[5m])) by (route, env)`
