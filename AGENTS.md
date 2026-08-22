# AGENTS.md — Observability Stack

## O que é

Stack Docker (Grafana + Prometheus + Tempo) para observabilidade centralizada. Não é uma aplicação — é infraestrutura. Os apps (ex: Laravel) se conectam via rede Docker compartilhada `observability`.

## Comandos essenciais

```bash
docker compose up -d       # Sobe a stack
docker compose down         # Para tudo
docker compose logs -f      # Logs em tempo real
./setup.sh                  # Setup completo (cria rede + sobe stack)
```

## Arquitetura

- **Rede**: `observability` (bridge) — compartilhada entre este repo e apps clientes
- **Prometheus**: descobre serviços via DNS na rede `observability` (job `beyla`)
- **Tempo**: recebe traces via OTLP HTTP na porta 4318, gera métricas e envia ao Prometheus via remote write
- **Grafana**: auto-provisiona datasources (Prometheus, Tempo) e dashboards da pasta `dashboards/`

## Convenções

- Configs de infra ficam em YAML na raiz de cada serviço (`prometheus/`, `tempo/`)
- Datasources e dashboards são provisionados via `provisioning/` (API v1 do Grafana)
- Dashboards são JSON puro em `dashboards/`, um arquivo por dashboard
- O `docker-compose.observability.yaml` dos apps clientes usa a mesma rede e expõe portas para scrape/OTLP

## Gotchas

- O Prometheus scaneia `localhost:9090` para si mesmo — não remover esse target
- Beyla espera DNS SRV discovery na rede, não IP fixo
- Grafana entra com credenciais padrão (admin/admin) — trocar em produção
- Volumes de dados (`prometheus-data`, `tempo-data`, `grafana-data`) persistem entre restarts

## References

- Grafana Beyla: https://grafana.com/docs/beyla/latest/
- OTLP HTTP receiver: porta 4318 no Tempo
