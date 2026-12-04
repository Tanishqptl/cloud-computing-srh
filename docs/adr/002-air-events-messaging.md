# ADR 002: Air Events Messaging (Pub/Sub vs. Kafka)

## Status
Accepted

## Context
Launch customer SHP07 (Helix Pharma) generates air freight events alongside ocean freight events. Ocean events use self-managed Kafka on GKE; air events arrive via an App Engine webhook (`tanisha-516616`, `europe-west3`) feeding Pub/Sub and `freight.air_events_raw` in BigQuery.

## Decision
Use Google Cloud Pub/Sub (with ordering keys on `shipment_id`, dead-letter topic after 5 delivery attempts, message retention for replay, and `event_id` deduplication downstream) for air events, while keeping Kafka for ocean events.

## Consequences
- **Cost & Effort:** Serverless App Engine, Pub/Sub, and BigQuery scale with usage and avoid ongoing broker/disk/upgrade management on GKE.
- **Ordering & Replay:** Ordering keys preserve per-shipment order, downstream consumers deduplicate by `event_id`, and `seek` replays history when retention is enabled upfront (whereas Kafka keeps logs by default).
