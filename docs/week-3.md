# Week 3 — Freight Lakehouse & Delay Prediction

## Lakehouse & Reliability Comparison
- Built bronze_events, silver_events, and gold_carrier_reliability in workspace.default with Delta time travel and RESTORE TABLE.
- Compared batch vs. stream/replay vs. gold reliability counts.

## Delay Prediction (lane only vs. with carrier)
- Trained lane_only and with_carrier models on arrived OCEAN shipments and compared against always_on_time_accuracy in MLflow.
- with_carrier cannot be used before selecting a carrier; lane_only works earlier.

## Launch Customer Fit
- Good for auditable history, time travel, and batch/ML; less ideal for ultra-low latency or minimal overhead.

## Stretch & Teardown
- Dashboard: Queried gold_carrier_reliability in SQL Editor and added results to a dashboard.
- Booking-time model: Added features known at booking time to the shipment query and logged a comparison run in MLflow.
- Partitioning: Partitioned silver by DATE(event_time) so single-day queries prune other date partitions and scan less data.
- Teardown: Verified no active Dataflow jobs, Dataproc clusters, or Compute instances are running on GCP.
