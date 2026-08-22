#!/bin/bash

# Script para configurar a stack de observabilidade centralizada

echo "=== Configurando Stack de Observabilidade Centralizada ==="

# Criar rede compartilhada se não existir
echo "Criando rede compartilhada..."
docker network create observability 2>/dev/null || echo "Rede já existe"

# Iniciar stack central
echo "Iniciando stack central (Prometheus, Tempo, Grafana)..."
cd /home/thiago/Sites/grafana
docker compose up -d

echo "=== Stack Central Iniciada ==="
echo "Grafana: http://localhost:3000"
echo "Prometheus: http://localhost:9090"
echo "Tempo: http://localhost:3200"

echo ""
echo "=== Para iniciar uma aplicação, execute: ==="
echo "cd /home/thiago/Sites/laravel"
echo "docker compose -f docker-compose.observability.yaml up -d"
