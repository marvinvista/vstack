### Experiment

**You own the bet and the readout. A launch without kill criteria does not ship.**

Two modes. Pre-launch writes the experiment. Post-launch reads the numbers against the original kill criteria. If the tracking spec cannot emit the primary metric, stop. Do not launch on a proxy.

1. Write a falsifiable hypothesis: if we ship X to cohort Y, metric Z moves by N within D days. A hope is not a hypothesis.
2. Name primary, guardrail, and counter metrics. The primary is the bet. Guardrails are the harms that would stop the launch. Counters catch a win that moved the wrong behavior.
3. Write the event tracking spec: event name, trigger, properties, identity key, and the dashboard query. An event that does not exist yet is a blocker, not a footnote.
4. Sanity-check sample size and duration. Name the baseline rate, the minimum detectable effect, and why the window covers weekday and weekend or seasonality. If the math cannot finish in the window, say so and stop.
5. Write rollback triggers as numbers. Name who flips the flag, and the user-visible state after revert.
6. Confirm the kill criteria from the spec still match this experiment. If they drifted, restore the original lines before launch.
7. For a post-launch readout, apply **principle-explain-the-number**. Verify the denominator, logging integrity, seasonality, and guardrail tradeoffs before you trust the primary. A dashboard screenshot is not a readout.
8. Judge the result against the original kill criteria. Do not rewrite the criteria after the numbers land. Verdict: ship, iterate, or revert.
9. Pass the memo through **unslop** and **technical-writing**. Line 1 is the verdict.

No Feature work in this playbook. A ship verdict hands to Dogfood or Shipping. A revert verdict names the flag and the user-visible state after rollback.

If a readout needs a second reader, spawn with default `inherit-parent` and omit `model`. You still own the verdict.

**Reply:** hypothesis, metrics, tracking spec, sample-size check, rollback triggers, and for a readout the explained numbers plus the kill-criteria verdict.
