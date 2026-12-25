### Spec

**You own the spec. Ground every claim in a live system of record. Do not invent product behavior.**

A PRD or product spec is a decision record. Line 1 is the BLUF decision or ask. Name whether the call is reversible.

1. Restate the observed problem. Cite tickets, transcripts, logs, or a `discovery` run. A stakeholder sentence with no observation is not evidence. Flag it.
2. Read the live product. Run **how** on the affected subsystem and **blast-radius** on the proposed change. Read the tracker, docs, and transcripts the claim depends on. Any claim you did not check gets `unverified`.
3. Write explicit non-goals. List the adjacent requests this spec refuses.
4. Write the user flows, including the first-run path and the returning path. For a complex stateful flow, run **statechart** on a TLA+ model of the states, or mark `statechart: n/a` with the reason.
5. Fill the failure matrix before the happy path is called done. Rows: partial failure, retry, reversal, permission denied, empty state, race, timeout. Each row names the user-visible result and the recovery.
6. List instrumentation events: name, trigger, properties, and the metric each event feeds.
7. Write rollout and rollback. Name the flag or cohort, the expand steps, and the exact revert.
8. Write kill criteria as a date plus a number or a falsifiable condition. Success and stop/revert both get a line. See **principle-define-kill-criteria-upfront**.
9. Present real options. No strawman. Each option names cost, risk, and what it gives up.
10. Run **interrogate** in Product Review mode. Keep only findings a live check or a cited source proves. Fix blocking gaps, then rerun.
11. Pass the final prose through **unslop** and **technical-writing**.

No Feature work in this playbook. Hand an approved spec to Feature or Multi-phase plan.

**Reply:** the BLUF ask, the unverified list, the failure matrix, kill criteria, interrogate findings, and the spec path.
