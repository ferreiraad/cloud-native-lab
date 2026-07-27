# Observability Labs

Hands-on exercises for observability in cloud-native environments.

## Overview

Observability encompasses three pillars: **metrics**, **logs**, and **traces**.
In modern cloud-native systems, a fourth concern — **alerting** — connects
these signals to actionable responses.

## Learning Roadmap

| Area                                     | Technology              |
|------------------------------------------|-------------------------|
| [prometheus/](prometheus/)               | Metrics collection       |
| [grafana/](grafana/)                     | Metrics visualisation    |
| [opentelemetry/](opentelemetry/)         | Traces, metrics, logs    |
| [logging/](logging/)                     | Log aggregation          |
| [metrics/](metrics/)                     | Application metrics      |
| [tracing/](tracing/)                     | Distributed tracing      |
| [alerting/](alerting/)                   | Alerting rules           |

## Concepts

### Liveness vs Readiness vs Startup Probes

These are Kubernetes health checks, not application-level observability:

- **Liveness probe**: Is the container still alive? If it fails, the container restarts.
- **Readiness probe**: Is the container ready to serve traffic? If it fails, it is removed from Service endpoints.
- **Startup probe**: Has the container finished starting? Protects slow-starting apps from premature liveness failures.

```yaml
livenessProbe:
  httpGet:
    path: /healthz
    port: 8080
  initialDelaySeconds: 5
  periodSeconds: 10

readinessProbe:
  httpGet:
    path: /ready
    port: 8080
  initialDelaySeconds: 3
  periodSeconds: 5

startupProbe:
  httpGet:
    path: /healthz
    port: 8080
  failureThreshold: 30
  periodSeconds: 2
```

### Application Metrics

Application metrics are custom counters, gauges, and histograms exposed by the application.
Common format: Prometheus exposition format (text-based).

Example endpoint: `GET /metrics`

```text
# HELP http_requests_total Total number of HTTP requests
# TYPE http_requests_total counter
http_requests_total{method="GET",status="200"} 1234
```

### Infrastructure Metrics

Metrics collected from nodes, Pods, and cluster components:

- Node Exporter: CPU, memory, disk, network on nodes
- kube-state-metrics: Kubernetes object state
- cAdvisor: Container resource usage

### Logs

In Kubernetes, container logs are written to stdout and stderr:

```bash
kubectl logs <pod> -n <namespace>
kubectl logs -f <pod> --tail=100 -n <namespace>
```

For centralised log aggregation, use:
- Loki + Promtail (with Grafana)
- Elasticsearch + Fluentd/Fluent Bit (EFK stack)
- Cloud-provider native logging

### Traces

Distributed tracing shows the path of a request across services.

Key concepts:
- **Span**: a single operation (e.g., a DB query or HTTP call)
- **Trace**: a tree of spans representing an end-to-end request
- **Context propagation**: passing trace headers between services (W3C TraceContext)

Popular tools: Jaeger, Zipkin, Tempo (Grafana)

## Prometheus

[Prometheus](https://prometheus.io/) is a CNCF graduated project for monitoring and alerting.

```bash
# Query example
rate(http_requests_total[5m])
up{job="kubernetes-nodes"}
```

## Grafana

[Grafana](https://grafana.com/) provides dashboards and visualisation for metrics from Prometheus,
Loki, Tempo, and other data sources.

## OpenTelemetry

[OpenTelemetry](https://opentelemetry.io/) (OTel) is a CNCF project providing vendor-neutral
APIs, SDKs, and tools for collecting telemetry data (traces, metrics, logs).

- **SDK**: instrument your application code
- **Collector**: receive, process, and export telemetry
- **OTLP**: OpenTelemetry Protocol for data transport

> A large observability stack (Prometheus operator, Grafana, Loki, Tempo) will not be
> installed automatically. Labs will provide step-by-step instructions when needed.
