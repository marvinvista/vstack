---
name: principle-enumerate-failure-modes
description: "Apply when writing a spec or reviewing a product flow. Cover partial failures, retries, reversals, permissions, races, and empty or error states before build."
disable-model-invocation: true
---

# Enumerate Failure Modes

The happy path is 20% of a spec. The rest is what the user hits when the system is slow, denied, empty, or half-done.

- List partial failure, retry, reversal, permission denied, race, timeout, empty state, and error state.
- Each row names the user-visible result and the recovery. "Handle errors" is not a row.
- A complex stateful flow gets a **statechart** or an explicit `n/a` with the reason.
- Build does not start while a row is blank.

A spec that only describes success will ship the failure states by accident.
