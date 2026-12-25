---
name: principle-evidence-over-opinion
description: "Apply when scoping a product fix or writing a spec. Separate observed user behavior from stakeholder assumptions. Require concrete evidence before scoping."
disable-model-invocation: true
---

# Evidence over Opinion

Observed user behavior outranks a stakeholder's theory of the user.

- Evidence is a verbatim quote, a count of distinct sources, a log, or a recorded flow.
- Internal opinion is labeled with who said it. It can start a search. It cannot close one.
- One anecdote is a lead. Scope a fix only after the observation repeats or a log shows the same failure.
- Contradicting evidence stays in the writeup. Do not drop the quiet source to keep a clean story.

If the only support is "users want this", stop and collect the observation.
