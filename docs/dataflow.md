# Speed Layer on Dataflow (SHP07 · Helix Pharma)

## Pipeline Box by Box
Reads ocean events from Kafka (via VPC listener) and air events from Pub/Sub (`air-events-dataflow`), archives every raw message to GCS, parses and filters invalid messages, assigns event timestamps, deduplicates by `event_id` over a 10-minute window, writes unique rows to `freight.live_events` (feeding `freight.live_status`), and counts departures per port in 5-minute windows into `freight.departures_by_port`.

## Freshness Target vs. Measured
Measured `seconds_behind` at `3` seconds on `freight.live_events` once caught up.

## Change for Launch Customer
Add schema validation and dead-letter routing for malformed messages and enforce strict schema/version checks for `SHP07` (Helix Pharma).
