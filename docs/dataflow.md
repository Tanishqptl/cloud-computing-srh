# Speed Layer on Dataflow (SHP07 · Helix Pharma)

## Pipeline Box by Box
Reads ocean events from Kafka (via VPC listener) and air events from Pub/Sub (`air-events-dataflow`), archives raw messages to Cloud Storage, parses and drops invalid events (`parse_event`), sets event timestamps (`event_timestamp`), deduplicates by `event_id` (`dedupe_key`), writes unique rows to `freight.live_events` (feeding `freight.live_status`), and counts departures per port in 5-minute windows into `freight.departures_by_port`.

## Freshness Target vs. Measured
Measured `seconds_behind` at `3` seconds on `freight.live_events` once caught up.

## Change for Launch Customer
Add dead-letter routing for rejected/malformed messages and strict schema/version checks for `SHP07` (Helix Pharma).
