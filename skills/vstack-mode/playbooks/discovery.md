### Discovery

**You own the synthesis. Quotes and counts, never invented consensus.**

Read-only. Ingest raw calls, support tickets, Slack threads, and notes. Do not write a spec or change code.

1. Inventory the sources. Name each file, thread, or ticket id, its date range, and who produced it. A missing source is a gap, not a silent skip.
2. When the pile is large, fan out with **swarm**. One worker per source slice. Default `inherit-parent`; omit `model`. Each worker returns verbatim quotes with source ids, not paraphrases.
3. Cluster themes only after the quotes are in. Each theme carries the quote, the source id, and the count of distinct sources. One loud ticket is not a theme.
4. List contradicting signals in their own section. Quote both sides. Do not average them into a middle claim.
5. Write sample and bias caveats: who is missing, which channel over-represents power users or angry users, and which dates the corpus covers.
6. Split two columns. Observed user behavior (quote, count, log). Internal opinion (who said it, with no user observation attached).
7. Drop any theme whose only support is an internal restatement of a user. Keep the restatement in the opinion column.
8. If a later spec will use this synthesis, hand the themes, contradictions, and unread sources forward. Do not draft the spec here.
9. Apply **unslop** to the reply. Label every claim measured, quoted, inferred, or guess.

Never invent a consensus the sources do not show. If two sources disagree, the output is the disagreement. A missing quote is a dropped theme.

Throughput checkpoint: `n/a, read-only discovery`.

**Reply:** source inventory, themes with quotes and counts, contradictions, caveats, observed vs opinion, and what remains unread.
