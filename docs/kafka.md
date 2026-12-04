# Session 5: Kafka on GKE

## Topic Describe Output While Broker Was Down
Topic: ocean-events     Partition: 0    Leader: 0       Replicas: 0,1,2 Isr: 0,2        Elr:    LastKnownElr:
Topic: ocean-events     Partition: 1    Leader: 2       Replicas: 1,2,0 Isr: 0,1,2      Elr:    LastKnownElr:
Topic: ocean-events     Partition: 2    Leader: 2       Replicas: 2,0,1 Isr: 0,1,2      Elr:    LastKnownElr:

## Consumer Group ops-dashboard Before and After Reset
Before --to-earliest: Partition 0 lag 154, Partition 1 lag 144, Partition 2 current-offset 50, log-end-offset 193, lag 143.
After --to-earliest: Partition 0 current-offset 0, log-end-offset 156, lag 156; Partition 1 current-offset 0, log-end-offset 153, lag 153; Partition 2 current-offset 0, log-end-offset 198, lag 198.

## Shipment Partition Placement and Ordering
Shipment LIVE-SHP05-2bde59-000043 landed on Partition 2, and all events for that shipment stay on Partition 2. Kafka hashes the message key (shipment_id) to a partition so all events for one shipment remain ordered.

## Broker Failure and Producer Resilience
When freight-dual-1 was deleted, broker 1 left Isr (Isr: 0,2 on Partition 0) and a surviving replica led affected partitions while Kubernetes recreated the pod. The producer did not fail because replication factor is 3 with min.insync.replicas=2, so two in-sync brokers still acknowledged writes.

## Stretch Notes
- Two brokers down with acks=all fails (timeout / not enough replicas) because min.insync.replicas=2 cannot be met, preventing un-replicated data loss on a single surviving broker.
- Compacted topic shipment-status keeps only the latest event per shipment key so the ops dashboard can load current shipment states quickly.
- Raising partition-test from 3 to 6 partitions moved SHP07-1 from Partition 2 to Partition 5, showing that changing partition count shifts key-to-partition mappings and can disrupt cross-partition ordering.
- Self-run Kafka on GKE gives full control and lower base cost for SHP07 (Helix Pharma) than managed Kafka (Google Cloud Managed Service for Apache Kafka, Confluent Cloud, or Amazon MSK), while managed Kafka reduces operational and upgrade effort.
