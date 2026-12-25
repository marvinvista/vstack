---
name: principle-live-systems-of-record
description: "Apply before stating current product behavior, a metric, or ticket state. Verify against the real repo, tracker, and docs. Flag gaps instead of guessing."
disable-model-invocation: true
---

# Live Systems of Record

A claim about the product is true only after you read the system that owns it.

- Product behavior: read the live repo with **how**, and run the flow when a run is cheap.
- Metrics: read the dashboard or the query that feeds it. A remembered number is not a metric.
- Ticket state: read the tracker. Chat memory of a ticket is not the ticket.
- Docs and transcripts: cite the path or id. If the source is missing, write `unverified` and name the gap.

Do not fill a gap with a plausible default. An unverified claim stays labeled until a live read clears it.
