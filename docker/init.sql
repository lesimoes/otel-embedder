CREATE EXTENSION IF NOT EXISTS vector;

CREATE TABLE IF NOT EXISTS log_embeddings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  loki_ts TIMESTAMPTZ NOT NULL,
  content TEXT NOT NULL,
  embedding vector(768),
  trace_id TEXT,
  service TEXT,
  level TEXT,
  route TEXT,
  http_method TEXT,
  status_code INT,
  labels JSONB DEFAULT '{}',
  line_hash TEXT UNIQUE
);

CREATE INDEX IF NOT EXISTS log_embeddings_embedding_idx
  ON log_embeddings
  USING hnsw (embedding vector_cosine_ops);

CREATE TABLE IF NOT EXISTS log_embedder_cursor (
  id TEXT PRIMARY KEY DEFAULT 'default',
  last_ns BIGINT NOT NULL DEFAULT 0
);

INSERT INTO log_embedder_cursor (id, last_ns) VALUES ('default', 0)
ON CONFLICT (id) DO NOTHING;
