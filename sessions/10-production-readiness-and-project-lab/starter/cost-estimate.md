# Cost Estimate

| Service | Spent so far | What it was |
|---|---|---|
| Compute Engine | $0 | Lab VMs / short test runs |
| Kubernetes Engine | $0 | Not left running continuously |
| Dataflow | $0 | Pipeline test / dev runs |
| Dataproc | $0 | Clusters deleted after sessions (`europe-west3`) |
| BigQuery | $0 | Query and storage usage within free/low tier |
| Cloud Storage | $0 | Buckets / artifacts / staging files |
| Pub/Sub | $0 | Event generator and stream messages |
| App Engine | $0 | Minimal / scaled-down lab usage |
| **Total** | **$0** | **Tracked with credits excluded (`EXCLUDE_ALL_CREDITS`)** |

## What it would cost for a month in production

The workshops switch things off at the end of each session. Your launch customer's platform doesn't stop: estimate it running every hour of a 30-day month (730 hours). Use the spend above, or the [pricing calculator](https://cloud.google.com/products/calculator).

| Part of your platform | What runs | Per month |
|---|---|---|
| Ingestion & streaming | Pub/Sub + Dataflow worker(s) running 24/7 (730h) | ~$120 |
| Batch / analytics | Dataproc / BigQuery / Cloud Storage | ~$80 |
| Serving / monitoring | App Engine / Cloud Monitoring & alerts | ~$30 |
| **Total** | **Continuous 730-hour freight platform operation** | **~$230** |

## Against the budget

- Total per month against the budget: under or over, by how much.
  Estimated ~$230/month vs. a $500/month budget is under budget by ~$270/month (adjust once you confirm exact instance/worker sizes in the pricing calculator).
- The most expensive part, and why you need it.
  Always-on streaming/compute (Dataflow/Compute/Dataproc), needed to keep event freshness and near-real-time freight visibility within target latency.
- If you're over: what you'd change first, and what your launch customer would lose.
  Scale down worker count/machine types or switch non-urgent jobs from 24/7 streaming to scheduled batch runs; the customer would see higher processing latency or delayed updates during peak traffic.
