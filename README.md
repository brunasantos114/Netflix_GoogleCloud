# 🎬 Analytics de Filmes Nteflix — Engenharia de Dados

Pipeline completo de dados de filmes usando **Google Cloud Platform**, **BigQuery** e **Metabase**, com modelagem dimensional e visualização interativa.

---

## 🛠️ Tecnologias Utilizadas

| Ferramenta | Finalidade |
|---|---|
| **Google Cloud Platform (GCP)** | Infraestrutura cloud |
| **Google Cloud Storage (GCS)** | Landing zone e armazenamento dos dados RAW |
| **BigQuery** | Data warehouse e camada analítica |
| **Metabase (Docker)** | Visualização e dashboards |
| **Docker Desktop** | Containerização do Metabase |
| **SQL** | Transformação e modelagem dos dados |

---

## 📁 Arquitetura do Pipeline

```
Dados Brutos (CSV)
       │
       ▼
 Landing Zone (GCS)
       │
       ▼
   Dados RAW (GCS)
       │
       ▼
  BigQuery (Staging)
       │
       ▼
  Modelagem Dimensional
  (Fato + Dimensões)
       │
       ▼
   Views Analíticas
       │
       ▼
  Dashboard (Metabase)
```
---


## 🧠 Conceitos Aplicados

- **Landing Zone** — área de entrada dos dados, sem transformação
- **Dados RAW** — dados brutos armazenados como coletados
- **Dados Analíticos** — dados processados e prontos para análise
- **Modelagem Dimensional** — estrutura com tabelas fato e dimensões
- **Views SQL** — tabelas virtuais para organizar consultas
- **CTE (Common Table Expression)** — tabelas temporárias com `WITH` para organizar queries complexas
- **COALESCE** — tratamento de valores `NULL` nas queries
- **Regex** — extração e validação de padrões em strings
- **KPIs** — indicadores como média de avaliação, total de filmes e número de usuários

---

## 📊 Principais Métricas do Dashboard

- Média geral de avaliações dos filmes
- Filmes com maior e menor nota
- Distribuição de notas por gênero
- Desvio padrão das avaliações (consistência das notas)
- Total de filmes e usuários avaliadores

