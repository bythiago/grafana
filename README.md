# Observability Stack

Grafana + Prometheus + Tempo centralizado para aplicações com [Grafana Beyla](https://grafana.com/docs/beyla/latest/) (eBPF auto-instrumentation).

## Stack

| Serviço    | Porta  | Função |
|------------|--------|--------|
| Grafana    | 3000   | Dashboards e alertas |
| Prometheus | 9090   | Métricas (scrape + remote write do Tempo) |
| Tempo      | 3200/4318 | Traces via OTLP HTTP |

## Setup rápido

```bash
./setup.sh
# ou manualmente:
docker compose up -d
```

Grafana: `http://localhost:3000` (admin/admin)

## Conectando uma aplicação

A rede Docker `observability` é compartilhada entre este repo e os apps. Para instrumentar uma aplicação Laravel com Beyla, use o `docker-compose.observability.yaml` do repo da aplicação:

```bash
cd /home/thiago/Sites/laravel
docker compose -f docker-compose.observability.yaml up -d
```

Beyla expõe métricas no port 9090 e traces via OTLP HTTP (4318). O Prometheus descobre serviços automaticamente via DNS na rede `observability`.

## Estrutura

```
dashboards/          JSON dos dashboards importados no Grafana
prometheus/          Configuração do Prometheus (scrape configs)
provisioning/        Auto-provisioning de datasources e dashboards
tempo/               Configuração do Tempo (OTLP receiver + local storage)
docker-compose.yaml  Stack central
setup.sh             Script de setup rápido
```

## Dashboard padrão

- **Beyla Applications** (`dashboards/beyla-applications.json`): métricas de latência, throughput e erros de serviços instrumentados pelo Beyla.

## Notas

- Prometheus retem dados por 15 dias (`storage.tsdb.retention.time=15d`).
- Tempo usa storage local em volumes Docker.
- Métricas de service-graph e span-metrics são geradas pelo Tempo e enviadas ao Prometheus via remote write.
- Os dados e dashboards são provisionados automaticamente ao subir os containers.
