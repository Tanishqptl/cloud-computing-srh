WITH arrivals AS (
  SELECT carrier, shipment_id, DATE(event_time) AS arrival_date
  FROM events
  WHERE event_type = 'ARRIVED'
),
delayed AS (
  SELECT DISTINCT shipment_id
  FROM events
  WHERE event_type = 'DELAYED'
)
SELECT
  a.carrier,
  a.arrival_date,
  COUNT(DISTINCT a.shipment_id) AS shipments_arrived,
  COUNT(DISTINCT CASE WHEN d.shipment_id IS NOT NULL THEN a.shipment_id END) AS shipments_delayed,
  ROUND(
    (
      COUNT(DISTINCT a.shipment_id)
      - COUNT(DISTINCT CASE WHEN d.shipment_id IS NOT NULL THEN a.shipment_id END)
    ) * 1.0 / NULLIF(COUNT(DISTINCT a.shipment_id), 0),
    3
  ) AS on_time_share
FROM arrivals AS a
LEFT JOIN delayed AS d
  ON a.shipment_id = d.shipment_id
GROUP BY a.carrier, a.arrival_date
ORDER BY a.arrival_date, a.carrier
