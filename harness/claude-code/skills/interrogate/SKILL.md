---
name: interrogate
description: "Use for \"interrogate\", \"adversarial review\", \"multi-model review\", \"challenge this\", \"stress test this code\", \"find blind spots\", \"tear this apart\", or a Product Review of a spec, PRD, roadmap, or pricing bet. Adversaries try to break a change, design, or product document. Code findings survive only when a run proves them."
disable-model-invocation: true
---

# Interrogate

In Claude Code, read [the Claude Code adapter](../../docs/harness/claude-code.md) once per session before you follow this skill. It maps the Grok Build names in vstack skills to Claude Code.

Adversaries try to break a change or a design. A finding survives only when a run proves it. Report the findings. Do not apply fixes.

When the scope is a spec, PRD, roadmap, or pricing or product bet, run **Product Review** below. Code and architecture review stay on the path in Frame, Fan out, Verify, and Output.

## Frame

The scope is what the user names. Otherwise it is the branch diff from its merge base with the base branch, through the working tree. State the intent with the **in-your-own-words** skill, from the user's message, the commits, and the PR description. Ask the user when the intent is unclear.

## Fan out

Run Phase A steps 3 and 4 and Phase B of the **arena** skill, with four changes. Read the `interrogate reviewers` line in place of `arena runners` (default three seats of `inherit-parent`; omit `model` unless `/setup-vstack` pinned a slug). Copy the scope's uncommitted changes into each worktree. Spawn each adversary as `generalPurpose`. In place of the arena task and rationale, give each adversary the scope, the intent, and this brief:

> Break this change. Prove each finding with a run against the real code, such as a failing test, a repro script, or command output that shows the wrong behavior. For a design or plan, run a prototype or probe the current tree. Keep repros in your own worktree. Report each finding with a title, the exact command, the output it printed, and the output the intent requires. Leave out anything you did not run. That covers style, naming, structure, and risks that need a future change to matter. No findings is a valid result.

## Verify

Verify each finding per arena Phase F by rerunning its command. Keep a finding when the output shows the failure and the failure breaks the intent. Drop the rest. Merge findings that share a root cause.

Skip arena Phases C, D, and E. Adversaries find different failures, so the verdict keeps every verified finding, not one adversary's list.

## Output

- **Intent**: the restatement.
- **Findings**: for each verified finding, the command, its output, how it breaks the intent, and the adversaries that found it. Say "no verified findings" when none survive.
- **Dropped**: for each adversary, the count of dropped findings and why.

## Product Review

Use this mode for a spec, PRD, roadmap, or pricing or product bet. Do not apply the code-break brief. Do not change the document.

Fan out five adversaries, one lens each. Read the `interrogate reviewers` line (default `inherit-parent`; omit `model` unless `/setup-vstack` pinned a slug). Spawn each as `generalPurpose`. Give each the document, the intent, and its lens:

- **Skeptical Exec.** The ask is unclear, the options are strawmen, the kill criteria cannot fail, or the bet spends irreversible cost for a reversible learning.
- **Staff Engineer.** A claim about current behavior is unverified, a data-model or permission constraint is missing, or the failure matrix skips a retry, race, or migration.
- **Principal Designer.** The flow skips first-run, empty, error, or permission-denied. A UX fork was settled in prose that a prototype would have decided.
- **Risk/Ops/Support.** Rollback is unnamed, instrumentation cannot support the readout, or support will inherit a state the spec never described.
- **Impatient User.** The first-run path is longer than the job, a required field has no reason, or the recovery from failure needs a human.

A Product Review finding survives when it cites a live system, a verbatim source, or a contradiction inside the document. Drop taste, rewrite suggestions, and risks that need a future change to matter. Verify by opening the cited source or rerunning the cited check.

Output the same Intent / Findings / Dropped shape. Name the lens that found each surviving finding.
