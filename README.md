# Marketplace Test — Muninn Cache Benchmark

Projeto de demonstração da gem [Muninn](https://github.com/KaykyM2411/muninn) — cache versionado com invalidação automática via Redis.

O objetivo é comparar performance de uma API Rails servindo 350 imóveis por página:

- **Com Muninn (cache HIT)**: ~9ms com 0 queries SQL
- **Sem cache (N+1)**: ~1.5s com ~1.400 queries SQL

Ambos os controllers têm exatamente a mesma lógica — inclusive o N+1 — a única diferença é o cache.

## Stack

- Rails 7.1 (API-only)
- PostgreSQL 17 (Docker)
- Redis + Muninn
- Puma
- 102k propriedades · 500 proprietários · 50 bairros

## Setup

```bash
# PostgreSQL via Docker
docker run -d --name muninn-pg \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=marketplace_development \
  -p 5432:5432 postgres:17-alpine

# Redis via Docker
docker run -d --name muninn-redis \
  -p 6379:6379 redis:7-alpine

bundle install
rails db:create db:migrate
rails db:seed
rails s
```

## Rotas

| Rota | Cache |
|---|---|
| `GET /api/v1/properties` | `cache_action` (N+1 presente) |
| `GET /api/v1/properties/:id` | `cache_action` mode: "entity" |
| `POST /api/v1/properties/:id/update_price` | Invalida cache via `invalidates_namespace` |
| `GET /api/nocache/v1/properties` | Sem cache (N+1 presente) |
| `GET /api/nocache/v1/properties/:id` | Sem cache |

## Resultado

### Requisição individual (350 imóveis)

| | Tempo | Queries SQL |
|---|---|---|
| **Cache HIT** | **~9ms** | **0** (Redis) |
| Cache MISS | ~800ms | ~1.400 (N+1) |
| **Sem cache** | **~1.5s** | **~1.400 (N+1)** |

O N+1 com PostgreSQL via Docker gera ~1.400 queries por request. Com Muninn, após o primeiro MISS, todas as requests seguintes são servidas em ~9ms direto do Redis — sem tocar no banco.

## Estrutura

```
app/
├── controllers/
│   ├── api/v1/properties_controller.rb          # cache_action config
│   └── api/nocache/v1/properties_controller.rb  # sem cache
├── models/
│   ├── property.rb                              # invalidates_namespace
│   ├── owner.rb
│   ├── neighborhood.rb
│   ├── property_photo.rb
│   └── property_feature.rb
└── serializers/property_serializer.rb
db/
├── migrate/
└── seeds.rb                                     # 102k properties via bulk insert
config/initializers/
└── muninn.rb
```
