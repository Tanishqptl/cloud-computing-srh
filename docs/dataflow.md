

## Stretch Notes
- **Sliding Windows (`30m` size, `5m` slide):** Each `DEPARTED` event falls into 6 overlapping windows (`30 / 5 = 6`), producing rolling 30-minute departure counts every 5 minutes.
- **Session Windows (`GATE_IN` to `LOADED`):** Keying by `shipment_id` with `window.Sessions(gap)` groups events separated by less than the inactivity gap so dwell time (`max - min`) can be measured per container visit.
- **Allowed Lateness:** With default `allowed_lateness=0`, events arriving after the watermark passes the window end are dropped from `departures_by_port` (while still stored in unwindowed `live_events`).
