# Session 6: Air Events Through Pub/Sub

## Webhook URL and OCEAN (400) Response
- Webhook URL: https://tanisha-516616.ey.r.appspot.com
- OCEAN request response:
```http
HTTP/2 202 
content-type: application/json
x-cloud-trace-context: 2b03ad9ae061801ba26cfebbc6896c7a;o=1
date: Fri, 04 Dec 2026 17:02:48 GMT
server: Google Frontend
content-length: 35

{"message_id":"22710796523734566"}
```

## Step 6 Duplicates Query Output
```text
+----------+--------------------+-----------------+
| messages | pubsub_message_ids | distinct_events |
+----------+--------------------+-----------------+
|      608 |                608 |             569 |
+----------+--------------------+-----------------+
```

## Air Events Architecture: Pub/Sub vs. Kafka (SHP07 · Helix Pharma)
For SHP07 (Helix Pharma) air events, keeping Pub/Sub with App Engine and BigQuery fits well because it scales to zero with no idle cluster cost and avoids managing Kafka brokers, disks, and upgrades. Per-shipment ordering works through Pub/Sub ordering keys on `shipment_id`, while consumers still deduplicate on `event_id` to stay idempotent under at-least-once delivery. Replay works via `seek` when retention is set up in advance (unlike Kafka, where log retention is on by default), so we keep Pub/Sub for air events and keep Kafka for ocean events.
