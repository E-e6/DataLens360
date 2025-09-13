-- Embeddings
SELECT ML.GENERATE_EMBEDDING(MODEL 'textembedding-gecko', doc_text) FROM raw_docs;

-- Vector Index
CREATE OR REPLACE VECTOR INDEX datalens360.doc_embeddings_idx
ON datalens360.doc_embeddings(embedding);

-- Semantic Search
DECLARE q STRING DEFAULT 'login issue with 2FA';
WITH query_embed AS (
  SELECT ML.GENERATE_EMBEDDING(MODEL 'textembedding-gecko', q) AS q_emb
)
SELECT doc_id, doc_text
FROM datalens360.doc_embeddings, query_embed
ORDER BY VECTOR_DISTANCE(embedding, q_emb)
LIMIT 5;

-- Summarization
SELECT AI.GENERATE(
  MODEL 'text-bison',
  "Summarize these customer complaints into 3 bullet points"
);

-- Forecast
SELECT AI.FORECAST(
  MODEL 'time-series-forecast-v1',
  TABLE datalens360.daily_escalations,
  STRUCT(14 AS horizon)
);
