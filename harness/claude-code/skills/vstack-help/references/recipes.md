# Prompts worth copying

Swap in the real paths, skills, and done checks. Informal wording works.

## Understand

- `/vstack-mode read <thread>. restate the underlying issue in your own words, in plain english.`
- `/in-your-own-words <long or messy ask>`
- `/sharpen <the prompt you're about to send>`
- `/reframe <what you're building, in your own words>`
- `/vstack-mode investigate why <symptom>. give me what we know, what data you used, and your best hypotheses. don't change any code yet.`
- `use /how to understand <subsystem>. then use /why to find out why it broke recently.`
- `/recall my work on <topic> from last week, then read <issue>.`
- `/teach me why you implemented it this way and not <other way>. what did you trade off?`
- `/vstack-mode take over this branch. read the decision log, find what's done, and continue. don't redo finished work.`

## Build

- Bug: `/vstack-mode <symptom>. repro first, then fix and verify.`
- Bug in an app: `/vstack-mode repro this with /verify-<app>. if it repros on main, fix it and show me a video as proof.`
- Bug with a cheap test: `/vstack-mode repro <bug> first. if there's a cheap test path, /tdd it. then fix and rerun.`
- Feature: `/vstack-mode add <behavior>. <current output> stays byte-identical. verify both.`
- Refactor: `/vstack-mode move <code> into one module, zero behavior change. record the current output first and prove it's unchanged after.`
- Perf: `/vstack-mode <operation> takes <time> on <fixture>. trace it, fix the measured cause, show me before and after.`

## Product Manager flow

`/office-hours` → Feasibility → `/prototype` → Spec + `/interrogate` → Dogfood → Experiment → `/reflect`. Use **statechart** when the flow is stateful.

- `/office-hours is this worth building? <idea in your own words>`
- `/vstack-mode feasibility for <feature>. read the live repo. what exists, what will bite, where the effort sits. don't estimate yet.`
- `/vstack-mode prototype 2-3 genuinely different options for <ux fork>. screenshots of each. don't write the spec yet.`
- `/vstack-mode write a spec for <feature>. ground every claim in the repo, tickets, and transcripts. flag anything unverified. run interrogate in Product Review mode before sharing.`
- `/interrogate this spec in Product Review mode. don't rewrite it. keep only findings a live check or a cited source proves.`
- `/vstack-mode dogfood the staging build of <feature> as a first-time user. worst-case inputs, permissions, empty and error states. file issues with repro steps.`
- `/vstack-mode write the launch experiment for <feature>. falsifiable hypothesis, primary plus guardrail plus counter metrics, tracking spec, rollback triggers, kill criteria.`
- `/vstack-mode readout for <feature>. explain the number. judge against the original kill criteria.`
- `/statechart` the stateful flow before the spec calls it done.
- `/reflect capture the launch post-mortem so the next spec doesn't miss the same edge case.`

## Design and plan

- `/office-hours is this worth building? <idea in your own words>`
- `/office-hours help me think through this side project before I write any code.`
- `/vstack-mode prototype a few options for <feature>. take screenshots or videos for me to compare.`
- `/vstack-mode we need <feature>. /architect it first, and answer open questions with prototypes. let me review before proceeding.`
- `/vstack-mode write a tutorial for how i would use <new package> first. then /teach me why it beats the current one.`
- `ask /arena for a second opinion on this thread and our approach.`
- `/vstack-mode turn this design into a plan. small verifiable PRs, each with its own verification steps.`
- `/vstack-mode plan the migration of <library> to <target>. small verifiable PRs. the result must match the original exactly, bugs included.`

## Review and ship

- `/interrogate the whole branch, but skeptically. don't change anything yet. no nitpicks unless it's a real bug or regression.` Read the Dropped list too.
- `/no-prose <dir or repo>` audits agent-facing markdown, encodes enforceable rules in code and lints, and prunes the rest by blinded ablation.
- `/create-formal-verification-skill prove <property> holds in <module>, even when <steps> interleave or retry.` After merges or refactors in that code: `/maintain-formal-verification-skill`.
- `/swarm check every package under <dir> against its check script. one worker per package. one report.`
- `/vstack-mode open the pr. small ordered commits, evidence in the description.`
- `/vstack-mode babysit this pr. get it green.` For status only: `/vstack-mode check on pr <number>. anything outstanding?`
- `/vstack-mode land the stack.`

## Away and back

- `/vstack-mode im going to bed. <goal> in a fresh worktree off <base>. done means <checks>. keep a decision log. don't ask me before committing. /loop until done. if you're truly stuck after a few hours, stop and write up why.`
- `/show-me-your-work catch me up on what you did last night.` Read its Attention section first.
- `/ketchup` catches you up on this chat since your last message and lists every call that waits on you.
- `/vstack-mode full autopilot on this queue. each item is independent.`
- `/vstack-mode autopilot these changes, but don't merge. i'll land them.`
- `/reflect capture what we learned so the next run doesn't repeat it.` Approve only edits that change a future decision.
- `/bro` restates the last reply in plain words.
