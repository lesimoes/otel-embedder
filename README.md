# Otel Embedder

A background worker that polls OpenTelemetry logs from Loki, generates vector embeddings with OpenAI, and stores them in PostgreSQL (pgvector) for semantic search over log data.

The service runs on a polling loop: it fetches new log lines since the last cursor, embeds them in batches, and persists the results along with metadata such as trace ID, service name, HTTP route, and status code.

**Status: work in progress.**

## Stack

- NestJS
- Loki
- PostgreSQL + pgvector (storage)
- LangChaing

## Configuration

Copy `.env.example` to `.env` and set `OPENAI_API_KEY` before running locally or with Docker Compose.
