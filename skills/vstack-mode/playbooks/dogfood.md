### Dogfood

**You own the pre-launch pass. Drive the real staging or preview build like a skeptical first-time user. Do not fix. File.**

A green CI run is not dogfood. The pass is the live build, walked as a user who has never seen the happy path.

1. Name the build: URL, commit, flag state, and the account roles you will use. A local mock is the wrong surface.
2. Drive UI with **control-ui**. Drive CLI, TUI, or a local server with **control-cli**. Walk the first-run path with no prior knowledge of the happy path.
3. Hit worst-case inputs: empty, huge, unicode, paste, double-submit, back button, refresh mid-flow, and slow network if the surface allows it.
4. Switch permissions. Repeat the flow as the lowest role, a role that should be denied, and a logged-out user. Record the exact denial or leak.
5. Force empty and error states. Kill a dependency if staging allows it. Retry. Reverse the action. Confirm the user can recover without a support ticket.
6. Compare each failure to the spec's failure matrix. A matrix row with no live check is an untested row, not a pass.
7. File each issue with a title, repro steps, expected vs actual, screenshot or transcript path, and severity. A vibe is not an issue.
8. Stop at the report. Hand confirmed defects to Bug fix. Do not patch during dogfood.
9. If a path needs a second driver, spawn with default `inherit-parent` and omit `model`. You still own the issue list.

No PR from this playbook. Confirmed defects go to Bug fix. Untested matrix rows go back to Spec.

Throughput checkpoint: `n/a, pre-launch dogfood`.

**Reply:** the build under test, the paths walked, issues with repro and evidence, untested matrix rows, and what you could not reach.
