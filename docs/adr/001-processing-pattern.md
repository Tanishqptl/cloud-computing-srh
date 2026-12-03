# ADR 001: Processing Pattern for SHP07
Choice: Kappa + scheduled BigQuery SQL rollups (<=60s freshness, one pipeline, ~$4-$22/mo vs $60 budget).

## Monthly Cost Estimate (Stretch)
| Box / Component | Mode | Est. Monthly Cost (USD) | Notes |
| :--- | :--- | :--- | :--- |
| Ingestion (Pub/Sub) | Live | $2 | Low-volume `SHP07` air events |
| Stream / Batch Compute | Live / Batch | $18 | Right-sized for 60s freshness |
| BigQuery Storage & Queries | Batch | $10 | Partitioned/clustered tables |
| Orchestration & Monitoring | Batch | $5 | Scheduled jobs + alerts |
| **Total** | | **$35 / mo** | **Within $60/mo budget** |
