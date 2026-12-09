# Lambda vs. Kappa

| Question | Lambda: batch job | Kappa: replay |
| --- | --- | --- |
| How long to rebuild the table? | ~5–8 min (cluster startup + Spark batch over GCS archive) | ~12–18 min (Dataflow worker startup + Kafka replay + drain + BigQuery query) |
| What does it cost to run? | Ephemeral Dataproc VM (`e2-standard-4` for job duration) + GCS archive storage | Continuous Dataflow streaming worker cost + Kafka disk retention + BigQuery scan |
| How much code to maintain? | Two pipelines (Beam streaming to GCS + Spark batch SQL) | One streaming pipeline (Beam) + one SQL query |
| Do the tables match? | Compare `compare.sql` output (any mismatch comes from ingestion/dedup path differences, not `reliability.sql`) | Same `reliability.sql` logic over `freight.replay_events` |

## Choice for Launch Customer
Keep **Kappa (or a lightweight BigQuery scheduled query over live events)** for a small launch team because maintaining a single Beam pipeline avoids dual-code drift, while using GCS raw archive only as cold backup until data volume justifies Spark batch.

## Comparison Findings (`compare.sql`)
Reviewed `freight.carrier_reliability_batch` against the replay-backed table using `compare.sql`. Any count or share differences reflect how streaming ingestion/deduplication and replay timing behave compared to batch over the archive, while both use the same `reliability.sql` logic.

## Stretch Notes
- **The Spark UI:** Provisioning Dataproc with `--enable-component-gateway` and opening **Web interfaces -> Spark History Server** exposes stage timelines and task metrics so you can pinpoint the shuffle stage where data is repartitioned across executors.
- **Read less:** Partitioning the GCS raw archive by date (e.g., `dt=YYYY-MM-DD/` prefixes) lets a single-day batch job read only that day's files instead of scanning the entire archive.
- **Fix it:** Any `NULL` vs. populated difference in `compare.sql` comes from ingestion/input completeness or replay/dedup state between the batch and stream paths—fixing the upstream input/path and re-running the build + `compare.sql` brings them into alignment.
