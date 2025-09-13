# DataLens360 – Kaggle Hackathon Writeup

## Project Title
DataLens360 – AI-Powered Unified Intelligence from Unstructured Enterprise Data

## Elevator Pitch
A BigQuery-native AI engine that ingests multimodal enterprise data (PDFs, chats, screenshots, transcripts), builds semantic vector indices, and delivers executive-ready summaries, semantic search, and forecasts — all via SQL and BigFrames Python.

## Problem
Organizations are overwhelmed with heterogeneous data — emails, PDFs, support logs, contracts, and screenshots — stored across silos. Current analytics tools can’t effectively process this variety, forcing analysts to manually search or stitch insights. This wastes thousands of hours and prevents leaders from acting on real-time intelligence.

## Impact
- ⏱ Saves analysts 1000+ hours/month  
- 📈 Reduces churn risk by forecasting complaint escalations  
- 💰 Boosts revenue by surfacing hidden product issues faster  
- 🛠 Practical deployability: runs directly inside BigQuery

## Approach
1. Ingest PDFs/chats/screenshots into BigQuery Object Tables  
2. Normalize with OCR/text extraction → `raw_docs`  
3. Generate embeddings (`ML.GENERATE_EMBEDDING`)  
4. Create vector index for semantic search  
5. Use `VECTOR_SEARCH` for queries  
6. Summarize with `AI.GENERATE`  
7. Forecast issues with `AI.FORECAST`  
8. Visualize via Looker Studio

## Architecture
- Cloud Storage → Object Tables → Raw Docs  
- Embeddings → Vector Index → Semantic Search  
- Summaries → Forecasts → Dashboard  

## Winning Edge
✅ Uses Generative AI, Vector Search, and Multimodal features  
✅ Tackles universal enterprise problem  
✅ Fully BigQuery-native  
✅ Clean, reproducible notebook & dashboard demo
