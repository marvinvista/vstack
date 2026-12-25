### Feasibility

**You own the pre-sprint scope. Answer from the live codebase, in plain language, before anyone estimates.**

Read-only. No tickets sized, no code changed.

1. Restate the ask in one sentence. Name the user-visible change and the systems it claims to touch.
2. Run **how** on each named subsystem. Record what already exists: the current flow, the data shape, and the owner of each write.
3. Run **blast-radius** on the proposed change. Prove the one fact the change is safe because of, or show the fact is false.
4. List the constraints that will bite: data model, API shape, permissions, feature flags, migrations, and callers three hops out. Cite `file:line` or a live command. An unchecked constraint is `unverified`.
5. Name hidden dependencies and migration risks. Old callers, dual writes, backfills, and permission gaps count. A grep that finds nothing is still an answer.
6. Say where the real engineering effort sits. Separate new behavior from plumbing, migration, and permission work. Do not invent a day count.
7. If a permission or data-model constraint kills the ask, stop and say so. Do not soften it into a later-phase note.
8. If two designs remain open, route the fork to **prototype** before anyone estimates.
9. Apply **unslop** to the reply. Plain language. No architecture essay.

Throughput checkpoint: `n/a, read-only feasibility`. If a later spec needs this, hand the unverified list forward with the recommendation.

No PR. Hand a go to Spec, a fork to Prototype, and a stop back to the user.

**Reply:** what exists, the constraints that bite, hidden dependencies, where the effort sits, unverified claims, and a go / narrow / stop recommendation.
