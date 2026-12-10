# Lambda vs. Kappa: Freight Reliability

## Side-by-Side Comparison
- **Batch (Spark on Dataproc):** Recomputes daily `shipments_arrived`, `shipments_delayed`, and `on_time_share` from stored batch data using joins and `GROUP BY` shuffles (`Exchange`) into `freight.carrier_reliability_batch`.
- **Kappa / Replay (Dataflow + Kafka):** Replays Kafka events (`ocean-events`) through the streaming pipeline into `freight.carrier_reliability_stream`.

## Trade-offs & Decision
- **Rebuild time & cost:** Dataproc batch requires cluster startup and full dataset scan/shuffle; Kappa replays the Kafka log through Dataflow workers and requires draining/stopping active jobs once caught up.
- **Code maintenance:** Lambda maintains two separate processing paths (batch vs. stream) that can diverge; Kappa uses a single event-processing pipeline replayed from the log.
- **Batch vs. replay match:** Verified side-by-side via `compare.sql` on `freight.carrier_reliability_batch` and `freight.carrier_reliability_stream`.
- **Launch customer choice:** Use Kappa/replay for unified logic and near-real-time updates, paired with scheduled verification against batch/source snapshots when needed.
