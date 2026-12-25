# vstack

start multiple agents with `vstack-mode` with skills for applying rigorous principles to ship high quality work.


## install

### Grok Build

```bash
/add-plugin vstack
```

or from a local clone:

```bash
./scripts/install.sh --cursor
```

then enable the plugin if needed. `/setup-vstack` is optional unless you want to pin models, adjust a reasoning budget, or configure a multi-vendor panel.

### Claude Code

```bash
/plugin marketplace add marvinvista/vstack
/plugin install vstack
```

claude code prefixes plugin commands and agents, so `/vstack-mode` is `/vstack:vstack-mode`. the [claude code adapter](./docs/harness/claude-code.md) maps every other grok build name. `/vstack:setup-vstack` is optional and writes model choices to `~/.claude/rules/vstack-models.md`. grok build-only steps (bugbot, automations, custom modes) skip with a one-line note.

claude code installs a generated copy from [`harness/claude-code/`](https://github.com/marvinvista/vstack/tree/main/harness/claude-code). after you change skills, agents, the guide, or the adapter, run `node scripts/generate-vstack-harness-trees.mjs` and commit the result.

### Codex

```bash
./scripts/install.sh --codex
```

skills land in `~/.agents/skills/`. agents and the [codex adapter](https://github.com/marvinvista/vstack/blob/main/docs/harness/codex.md) copy into `~/.codex/vstack/`, and `~/.codex/AGENTS.md` points at those paths (self-contained; safe if the clone moves). pass `--link` to symlink instead for live local editing. restart codex if skills do not appear. `$setup-vstack` is optional and writes a `## vstack model configuration` section into `~/.codex/AGENTS.md`.

### all harnesses

```bash
./scripts/install.sh --all
```

pass `--link` to symlink instead of copy for Grok Build and Codex.

## get started

one required step:

1. use [`/vstack-mode`](./skills/vstack-mode/SKILL.md) whenever you're doing anything that requires rigor.

[`/setup-vstack`](./skills/setup-vstack/SKILL.md) (or `$setup-vstack` / `/vstack:setup-vstack`) is optional. run it only to pin specific models, adjust a reasoning budget, or configure a multi-vendor panel.

new here? the [vstack guide](./docs/guide/README.md) walks you through a first real task, from setup and prompting through verification and overnight runs. stuck, or unsure which skill fits? ask [`/vstack-help`](./skills/vstack-help/SKILL.md).

that's it. the other skills are situational, and the mode skill uses them for you as needed. out of the box, every role — code delegates, prose, judgment, panels, and swarm workers — defaults to `inherit-parent`: omit `model` on subagent spawns so each subagent inherits the model selected in the parent chat. [`/setup-vstack`](./skills/setup-vstack/SKILL.md) can pin any of it.

## usage

use [`/vstack-mode`](./skills/vstack-mode/SKILL.md) at the start of a task. it reads your request, picks from a set of playbooks, and runs the other skills as the steps need them.

pick `/vstack-mode` from the `/` menu before you type your task, so grok build attaches the skill to the message.

### just use [`/vstack-mode`](./skills/vstack-mode/SKILL.md)

this skill is the main shortcut. i use it whenever i need the agent to do rigorous engineering work. it comes with twenty-seven playbooks:

```
/vstack-mode this pr has a subtle bug where the scroll drifts every 750ms even when idle. repro
first, then fix and verify.
```

```
/vstack-mode i'm going to bed. land the stack even if ci flakes. i want everything merged by
morning.
```

<details>
<summary>the twenty-seven playbooks</summary>

| playbook | for |
|---|---|
| [investigation](./skills/vstack-mode/playbooks/investigation.md) | a read-only question. how does x work, why was y built this way, are we sure. |
| [bug fix](./skills/vstack-mode/playbooks/bug-fix.md) | reproduce a defect, root-cause it, and fix with runtime evidence. |
| [perf](./skills/vstack-mode/playbooks/perf-issue.md) | trace a measured slowness and improve it against a baseline. |
| [hillclimb](./skills/vstack-mode/playbooks/hillclimb.md) | sustained, scientific improvement of one metric against a target, looping hypotheses with before/after measurement and one commit per accepted win. |
| [runtime forensics](./skills/vstack-mode/playbooks/runtime-forensics.md) | diagnose a live symptom (leak, idle-cpu spin, glitch) from instrumentation. |
| [trace forensics](./skills/vstack-mode/playbooks/trace-forensics.md) | diagnose a captured profiling artifact (cpuprofile, trace, spindump, heap snapshot). |
| [feature](./skills/vstack-mode/playbooks/feature.md) | new or changed behavior, built from a named data shape. |
| [refactoring](./skills/vstack-mode/playbooks/refactoring.md) | a behavior-preserving change to structure or shape. |
| [prototype](./skills/vstack-mode/playbooks/prototype.md) | a throwaway sketch to make a design or behavioral decision cheaply, or to settle an empirical fork by observing it. |
| [visual parity](./skills/vstack-mode/playbooks/visual-parity.md) | pixel-exact ui equivalence between two implementations. |
| [authoring a skill](./skills/vstack-mode/playbooks/authoring-a-skill.md) | writing or editing a SKILL.md. |
| [eval](./skills/vstack-mode/playbooks/eval.md) | test how a skill or prompt change affects agent behavior, blinded. |
| [babysit](./skills/vstack-mode/playbooks/babysit.md) | drive a pr or a stack to merge-ready: conflicts, review threads, ci. |
| [shipping](./skills/vstack-mode/playbooks/shipping.md) | independently verify a green stack, then land the contiguous verified run bottom-up through github by default or origin when available. |
| [autonomous run](./skills/vstack-mode/playbooks/autonomous-run.md) | drive a long task to completion without stopping. |
| [autopilot-full](./skills/vstack-mode/playbooks/autopilot-full.md) | run independent prs to merged with one owner per pr. a swarm verifies each code-ready head, and every later change to the patch gets a fresh check. |
| [autopilot-stack](./skills/vstack-mode/playbooks/autopilot-stack.md) | autopilot-full without the merge. build and verify prs for the operator to review and land, stacking a pr only on a pr it builds on. |
| [session pickup](./skills/vstack-mode/playbooks/session-pickup.md) | resume or take over a prior agent's in-flight work. |
| [pause safely](./skills/vstack-mode/playbooks/pause-safely.md) | suspend in-flight work cleanly so it can be resumed later. |
| [multi-phase plan](./skills/vstack-mode/playbooks/multi-phase-plan.md) | work that spans phases or stacked PRs. |
| [worktree cleanup](./skills/vstack-mode/playbooks/worktree-cleanup.md) | reclaim disk by pruning merged or abandoned worktrees and stale ios simulators, safety-gated. |
| [opening a pr](./skills/vstack-mode/playbooks/opening-a-pr.md) | open a ready pr from small ordered commits with a conventional commits title and a briefing-style body. invoked at the end of every other playbook. |
| [spec](./skills/vstack-mode/playbooks/spec.md) | a PRD or product spec grounded in live systems of record, with a failure matrix, kill criteria, and a Product Review. |
| [discovery](./skills/vstack-mode/playbooks/discovery.md) | synthesize calls, tickets, Slack, and notes into themes with verbatim quotes and counts. |
| [feasibility](./skills/vstack-mode/playbooks/feasibility.md) | pre-sprint technical scoping against the live codebase, before anyone estimates. |
| [experiment](./skills/vstack-mode/playbooks/experiment.md) | launch, rollout, and post-launch readout judged against the original kill criteria. |
| [dogfood](./skills/vstack-mode/playbooks/dogfood.md) | pre-launch PM QA on the real staging or preview build. file issues. do not fix. |

</details>



when invoked it:

1. matches your task to a [playbook](./skills/vstack-mode/playbooks/) and opens a todo list whose first items are its steps, copied in verbatim.
2. routes to the other skills as the steps fire.
3. writes unslopped replies framed for the consumer and the maintainer.

the full rules and playbooks live in [`skills/vstack-mode/SKILL.md`](./skills/vstack-mode/SKILL.md).

to keep [`/vstack-mode`](./skills/vstack-mode/SKILL.md) on across turns, pick it from the `/` menu and press option+enter (mac) or alt+enter (windows) instead of enter. that makes it a [custom mode](https://cursor.com/docs/skills#using-a-skill-as-a-custom-mode), which grok build offers in the agents window and the cli. it stays in context every turn until you exit the mode. plain enter attaches it to one message only.

[`/vstack-mode`](./skills/vstack-mode/SKILL.md) works extremely well with grok build's `/loop` command. you can make grok build work for many hours without sacrificing rigor.

## skills

vstack ships sixty-nine skills. [`/vstack-mode`](./skills/vstack-mode/SKILL.md) runs most of these for you when a step needs them (`why`, `architect`, `arena`, `swarm`, `interrogate`, `unslop`, `no-comments`, `technical-writing`, `tdd`, and the principles). the table below is for when you want one directly:

```
/how do we cancel runs? do we have an n+1 when we look up every run to cancel?
```

```
/interrogate review this pr.
```

<details>
<summary>all skills</summary>

| skill | use it when |
|---|---|
| [`/vstack-mode`](./skills/vstack-mode/SKILL.md) | default entry point for any non-trivial task. |
| [`/vstack-help`](./skills/vstack-help/SKILL.md) | you're new to vstack, or unsure which skill, playbook, or principle fits. finds out what you're trying to do, answers that part, and hands you a prompt to type. runs only when you type `/vstack-help`. |
| [`/in-your-own-words`](./skills/in-your-own-words/SKILL.md) | you want the agent to play back your goal and the problem before it starts. runs only when you type `/in-your-own-words`. |
| [`/sharpen`](./skills/sharpen/SKILL.md) | you want a prompt made deeper, not bigger, before you send it: what a top professional would do that you didn't ask for, the raw material they'd start from, their methods and tools, and an outside check that the result is right. hands back the rewritten prompt, which asks the agent to prototype any choice an experiment can settle and leaves product and preference choices to you. doesn't do the task. runs only when you type `/sharpen`. |
| [`/office-hours`](./skills/office-hours/SKILL.md) | you have an idea and want YC Office Hours before any code: Startup mode for demand, Builder mode for a side project, or a pivot memo when nobody is using it yet. one question at a time, then a design doc or one-page decision memo. never writes code. runs only when you type `/office-hours`. |
| [`/reframe`](./skills/reframe/SKILL.md) | you can't name what you're building, so you can't ask an agent for it clearly. starts from your files and your own words. if they could describe more than one problem, it lists the two or three it could be, with the sign that tells each apart, and picks the likeliest. then it gives 8 to 12 expert terms ranked by how much they'd change what you build, each tied to the part of your description it names and to a real project whose link it checked. borrows terms from 2 or 3 neighboring fields that solved the same problem under other names, says where each analogy breaks, then rewrites your description with the new words. runs only when you type `/reframe`. |
| [`/how`](./skills/how/SKILL.md) | you want a walkthrough of how a subsystem works. |
| [`/why`](./skills/why/SKILL.md) | you want to know why something was built this way. answers from the record, not the code: the commits and pr discussions that introduced it and each later change, and other sources when that trail is thin. cites what the authors wrote, marks its own inferences, and says what the record does not answer. |
| [`/recall`](./skills/recall/SKILL.md) | you're starting or resuming work and want your recent context on a topic rebuilt from your own chat history and the shared record, handed back as a tight current-state brief. |
| [`/ketchup`](./skills/ketchup/SKILL.md) | you want what changed in this chat since your last message, in plain words and small visuals, with every item waiting on you listed and decidable from the reply alone, even when that makes the reply long. |
| [`/ketchup-video`](./skills/ketchup-video/SKILL.md) | you want the `/ketchup` catch-up as a short subtitled video of slides, with the calls waiting on you as text under it. |
| [`/blast-radius`](./skills/blast-radius/SKILL.md) | you have a small-looking change and want to know what else it could break, with the one fact it's safe because of proven by running code, not asserted. |
| [`/architect`](./skills/architect/SKILL.md) | you're about to write code that crosses a function boundary and want the caller's usage, types, and module shape settled first. |
| [`/arena`](./skills/arena/SKILL.md) | you want N parallel attempts at the same thing, then to grab the best parts of each. |
| [`/swarm`](./skills/swarm/SKILL.md) | you want N parallel workers across different slices or races, then one aggregated report. |
| [`/interrogate`](./skills/interrogate/SKILL.md) | you have a diff and want reviewers to try to break it, keeping only findings a run proves. for a spec, PRD, roadmap, or pricing bet, it runs Product Review with five adversarial lenses. |
| [`/automate-me`](./skills/automate-me/SKILL.md) | you want your own `-mode` skill, drafted from how you've actually worked. |
| [`/make-bot-ui`](./skills/make-bot-ui/SKILL.md) | you want a page or dashboard whose buttons wake a Grok Bot over a webhook, including the sender-key handoff and Tailscale. |
| [`/setup-vstack`](./skills/setup-vstack/SKILL.md) | you want to pick which models vstack uses per role. detects your models and writes a config rule. |
| [`/reflect`](./skills/reflect/SKILL.md) | a long task landed and you want the recipe captured as a skill edit. |
| [`/correct`](./skills/correct/SKILL.md) | you keep correcting agents for the same mistakes. mines history for mistake classes, fixes each at the highest level that works (architecture, then types, lint, and ci, then tests, with docs last), and keeps a table pairing each rule with what enforces it. |
| [`/no-prose`](./skills/no-prose/SKILL.md) | you want to cut agent-facing markdown bloat. inventories docs, rules, and skills, replaces enforceable claims with code, types, lints, or tests, deletes dead prose, and drops surviving text that fails blinded ablation. |
| [`/teach`](./skills/teach/SKILL.md) | you want to actually understand a change or subsystem, not just have it summarized. runs how + why and weaves one plain explanation, built up diagram by diagram. |
| [`/tdd`](./skills/tdd/SKILL.md) | you're fixing a bug and there's a cheap local test path. write the failing test first, then the fix. |
| [`/benchmark-checklist`](./skills/benchmark-checklist/SKILL.md) | you ran a benchmark or measured a speedup or regression. vets the number (limiter, tuning, errors, repeat runs, end-to-end relevance) before you report or act on it. |
| [`/no-comments`](./skills/no-comments/SKILL.md) | strip comments before review; spawns Comment Sicko, fixes accepted findings, offers encodings for claimed constraints. |
| [`/typescript-best-practices`](./skills/typescript-best-practices/SKILL.md) | you're reading or editing typescript. grounds the type-system-discipline principle in syntax. |
| [`/figure-it-out`](./skills/figure-it-out/SKILL.md) | no bundled playbook fits. designs a rigorous, auditable playbook for the task. |
| [`/show-me-your-work`](./skills/show-me-your-work/SKILL.md) | you want a reviewable decision trail. logs decisions to a tsv you can commit. |
| [`/create-verification-skill`](./skills/create-verification-skill/SKILL.md) | your project has no scripted way to prove app behavior. generates a project-local verify skill with a feature map, for any language or platform. |
| [`/maintain-verification-skill`](./skills/maintain-verification-skill/SKILL.md) | your verify skill's feature map has drifted from the app. source wave + one live pass, at most one PR of proven corrections. |
| [`/create-formal-verification-skill`](./skills/create-formal-verification-skill/SKILL.md) | tests can't reach the case that breaks a race, retry, state machine, parser, or unsafe code. verifies one property with the tool that fits and generates a project-local skill to recheck it on every change. |
| [`/maintain-formal-verification-skill`](./skills/maintain-formal-verification-skill/SKILL.md) | code your formal verification covers has changed since it was last checked. updates the model, harness, or properties to match the code, reruns, and says whether each failure is drift in the verification or a bug in the code. |
| [`/statechart`](./skills/statechart/SKILL.md) | someone who owns the behavior or proof needs to see it, not read a spec. checks a tla+ model or a lean 4 proof, draws it as mermaid, marks each rule break or unproven gap, and gives the shortest path to each one. |
| [`/unslop`](./skills/unslop/SKILL.md) | you're cleaning up writing. removes AI tells. |
| [`/deslop`](./skills/deslop/SKILL.md) | you're cleaning AI slop from the branch/staged diff before commit. |
| [`/control-ui`](./skills/control-ui/SKILL.md) | you need live UI proof on the real web/desktop/Electron app. |
| [`/control-cli`](./skills/control-cli/SKILL.md) | you need live CLI/TUI/server proof on the real process. |
| [`/bro`](./skills/bro/SKILL.md) | you want the last message restated in plain human language, no jargon. |
| [`/technical-writing`](./skills/technical-writing/SKILL.md) | layered doc standard (Diátaxis + Google developer style + STE + Global English) for docs, RFCs, readmes, PR descriptions, commit messages. |

</details>



### examples

mostly i type [`/vstack-mode`](./skills/vstack-mode/SKILL.md) at the start of a task and let it route to a playbook. the other skills fire as the steps need them. a few i reach for directly.


<details>
<summary>all the examples</summary>

```
bug fix:           /vstack-mode this pr has a subtle bug where the scroll drifts every 750ms even
                   when idle. repro first, then fix and verify.
perf:              /vstack-mode a big list takes a second or two to load even though we virtualize.
                   run a cpu trace and tell me why.
feature:           /vstack-mode build a small feature behind a feature flag. verify it really works.
prototype:         /vstack-mode build two prototypes of the markdown renderer so we can compare.
                   spawn an agent for each.
multi-phase:       /vstack-mode open source these skills as a plugin. nothing internal leaks, work
                   in a temp dir, show me the dependency graph first.
overnight run:     /vstack-mode i'm going to bed. land the stack even if ci flakes. i want
                   everything merged by morning.
babysit:           /vstack-mode check on pr 123. anything outstanding?
visual parity:     /vstack-mode the row spacing is too tall when this flag is on. the second image
                   is correct. repro and fix until it matches.
figure it out:     /vstack-mode i'm stepping away. migrate every caller from the synchronous store
                   to the new async one, keeping behavior identical. i want to trust it was done
                   right when i'm back.
how:               /how do we cancel runs? do we have an n+1 when we look up every run to cancel?
why:               /why is this feature flag not on yet?
architect:         design this instrumentation to be high signal with no false positives. /architect
                   this first.
arena:             /arena take my prompt to the arena verbatim. i want to compare their proposals
                   with yours.
swarm:             /swarm check every package under packages/ against its check.sh. one worker per
                   package. one report.
interrogate:       /interrogate review this pr.
tdd:               /tdd implement
unslop:            can we unslop and tighten the new changes?
reflect:           /reflect that took too long. capture what we learned so the next run doesn't
                   repeat it.
correct:           /correct
no-prose:          /no-prose
show-me-your-work: /show-me-your-work keep a decision trail i can review when i'm back.
automate-me:       /automate-me
help:              /vstack-help which skill should i use to review this branch?
office-hours:      /office-hours is this worth building? i have an idea for a tool that watches idle CI jobs.
spec:              /vstack-mode write a spec for <feature>. ground every claim in the repo and the tickets.
discovery:         /vstack-mode synthesize these call notes and tickets. quotes and counts, no invented consensus.
feasibility:       /vstack-mode feasibility for <feature>. what exists, what will bite, where the effort sits.
experiment:        /vstack-mode write the launch experiment for <feature>, including kill criteria.
dogfood:           /vstack-mode dogfood the staging build of <feature> as a first-time user. file issues.
```

</details>

## the `vstack-agent` and Comment Sicko subagents

[`/vstack-mode`](./skills/vstack-mode/SKILL.md) runs in the chat that receives it. that chat owns the playbook, the todo list, and every subagent spawn.

vstack also ships [`subagent_type: "vstack-agent"`](./agents/vstack-agent.md) as the wrapper for delegates spawned during a run. it reads `vstack-mode` in full, including its inline principles index, before doing any work. substituting `generalPurpose` skips that read and drifts. do not spawn `vstack-agent` to run the playbook itself.

[`/vstack-mode`](./skills/vstack-mode/SKILL.md) and [`subagent_type: "vstack-agent"`](./agents/vstack-agent.md) route through the same wrapper.

vstack also ships [Comment Sicko](./agents/comment-sicko.md), a read-only comment reviewer available as `subagent_type: "comment-sicko"`. usually invoke it through [`/no-comments`](./skills/no-comments/SKILL.md), not directly.

## principles

twenty-nine short skills, one principle each. `vstack-mode` indexes them inline and reads that index at task start. the standalone files are there so other skills can reference a principle by name, and so the index can point at the full rule for each.

<details>
<summary>all twenty-nine principles</summary>

| principle | group | rule |
|---|---|---|
| [laziness-protocol](./skills/principle-laziness-protocol/SKILL.md) | core | Bias toward deletion and the smallest change that solves the problem. |
| [foundational-thinking](./skills/principle-foundational-thinking/SKILL.md) | core | Apply before writing logic: choosing core types and data structures, sequencing scaffold-vs-feature work, asking what concurrent actors share. Get the data structures right so downstream code becomes obvious. |
| [redesign-from-first-principles](./skills/principle-redesign-from-first-principles/SKILL.md) | core | Redesign as if the requirement had been a foundational assumption from day one, instead of bolting it on. |
| [attack-the-premise](./skills/principle-attack-the-premise/SKILL.md) | core | Apply when two or more fixes that share one premise have failed the same gate. Write the premise down and test it directly before you write another fix that assumes it. |
| [subtract-before-you-add](./skills/principle-subtract-before-you-add/SKILL.md) | core | Remove dead weight, redundant validators, and stub references first, then build on the simpler base. |
| [minimize-reader-load](./skills/principle-minimize-reader-load/SKILL.md) | core | Count layers between question and answer, and hidden state in the reader's head; collapse one-caller wrappers and shrink mutable scope. |
| [outcome-oriented-execution](./skills/principle-outcome-oriented-execution/SKILL.md) | core | Apply during planned rewrites and migrations with explicit phase boundaries. Converge on the target architecture; don't preserve smooth intermediate states with throwaway compatibility code. |
| [experience-first](./skills/principle-experience-first/SKILL.md) | core | Choose user delight over implementation convenience; ship fewer polished features over more rough ones. |
| [exhaust-the-design-space](./skills/principle-exhaust-the-design-space/SKILL.md) | core | Build 2-3 competing prototypes and compare side by side before committing. |
| [build-the-lever](./skills/principle-build-the-lever/SKILL.md) | core | Apply to any non-trivial work, not just bulk work: edits, migrations, analyses, checks. Build the tool that does it or proves it (codemod, script, generator, or a skill your subagents follow) instead of working by hand. The tool is the artifact a reviewer can rerun. |
| [model-the-domain](./skills/principle-model-the-domain/SKILL.md) | architecture | Encode the domain in a structure instead of scattered conditionals. |
| [boundary-discipline](./skills/principle-boundary-discipline/SKILL.md) | architecture | Concentrate guards at system boundaries (CLI, config, network, external APIs); trust internal types and keep business logic in pure functions. |
| [type-system-discipline](./skills/principle-type-system-discipline/SKILL.md) | architecture | Make illegal states unrepresentable, brand semantic primitives, parse external data at boundaries, exhaust variants, derive from authoritative schemas. |
| [make-operations-idempotent](./skills/principle-make-operations-idempotent/SKILL.md) | architecture | Converge to the same end state regardless of partial prior runs. |
| [migrate-callers-then-delete-legacy-apis](./skills/principle-migrate-callers-then-delete-legacy-apis/SKILL.md) | architecture | Migrate callers and delete the old API in the same wave instead of preserving compatibility layers. |
| [separate-before-serializing-shared-state](./skills/principle-separate-before-serializing-shared-state/SKILL.md) | architecture | Eliminate the sharing first; serialize structurally only when one shared writer is a real invariant. |
| [prove-it-works](./skills/principle-prove-it-works/SKILL.md) | verification | Apply after completing a task, before declaring done. Verify against the real artifact (run the feature, read the actual value, inspect the diff), not a proxy, self-report, or 'it compiles.'. |
| [fix-root-causes](./skills/principle-fix-root-causes/SKILL.md) | verification | Trace each symptom back to the first place the system went wrong and fix it there. A guard is a fix only when the state it handles is legitimate. |
| [sequence-verifiable-units](./skills/principle-sequence-verifiable-units/SKILL.md) | verification | Apply to multi-step work (sweeps, migrations, runs of similar edits) and to how you stack commits and PRs. Break work into small units that each end in a verifiable state, check each before the next, and order delivery so the sequence proves itself to a reviewer. |
| [test-behavior-not-implementation](./skills/principle-test-behavior-not-implementation/SKILL.md) | verification | Apply when you write, change, or keep a test. Assert what the code's users can observe, so the test fails when that behavior breaks and keeps passing when only the internals change. |
| [explain-the-number](./skills/principle-explain-the-number/SKILL.md) | verification | Apply before you trust, report, or act on a number you measured: a speedup, a regression, a throughput, a latency, or an eval result. Find what limits it, and rule out that it measured something other than the work you think. |
| [guard-the-context-window](./skills/principle-guard-the-context-window/SKILL.md) | delegation | Route bulk to subagents; keep summaries in the main thread, not raw payloads. |
| [never-block-on-the-human](./skills/principle-never-block-on-the-human/SKILL.md) | delegation | Proceed, present the result, let the human course-correct after the fact; reserve confirmation for irreversible actions. |
| [encode-lessons-in-structure](./skills/principle-encode-lessons-in-structure/SKILL.md) | meta | Encode the rule as a lint, metadata flag, runtime check, or script instead of more text. |
| [live-systems-of-record](./skills/principle-live-systems-of-record/SKILL.md) | product | Verify current product behavior, metrics, and ticket state against the real repo, tracker, and docs. Flag gaps instead of guessing. |
| [evidence-over-opinion](./skills/principle-evidence-over-opinion/SKILL.md) | product | Separate observed user behavior from stakeholder assumptions. Require concrete evidence before scoping a fix. |
| [define-kill-criteria-upfront](./skills/principle-define-kill-criteria-upfront/SKILL.md) | product | Every product bet states success and stop/revert as a date plus a number or a falsifiable condition before work starts. |
| [enumerate-failure-modes](./skills/principle-enumerate-failure-modes/SKILL.md) | product | Cover partial failures, retries, reversals, permissions, races, and empty or error states before build. |
| [prototype-to-decide](./skills/principle-prototype-to-decide/SKILL.md) | product | When two paragraphs cannot settle a product or UX debate, build 2-3 clickable forks instead of debating prose. |

</details>

## bundled controls

`deslop`, `control-ui`, and `control-cli` ship in vstack. use them from `/deslop`, `/control-ui`, and `/control-cli` (or `$…` / `/vstack:…` on other harnesses).

grok build also ships a built-in `/autopilot` that watches a pr. inside `vstack-mode`, pr-status requests go to the [babysit playbook](./skills/vstack-mode/playbooks/babysit.md) instead. when a harness lacks Grok Build's built-in `create-skill`, author a `SKILL.md` directly with Agent Skills frontmatter (`name`, `description`).

## why are there no planning skills?

grok build already has a great plan mode which works great with vstack. but personally, i don't believe in planning. the best spec is code. if you do want to make a plan, [`/vstack-mode`](./skills/vstack-mode/SKILL.md) covers it, but it's not a default. 

## make it yours

`vstack-mode` is my style. you may not want exactly that.

type [`/automate-me`](./skills/automate-me/SKILL.md). it mines your recent transcripts, drafts a `<your-name>-mode` skill from how you've actually worked, and routes through vstack underneath. you keep vstack as the base and end up with your own routing skill alongside `vstack-mode`.

models are configurable too. out of the box every role is `inherit-parent`. type [`/setup-vstack`](./skills/setup-vstack/SKILL.md) only when you want to pin models, adjust a reasoning budget, or configure a multi-vendor panel. it detects the models you have access to and writes a small always-applied rule mapping each role (code, judgment, the review panels) to a model. every skill reads it and falls back to `inherit-parent` when the rule is absent, so you override only what you want.

when a default changes, a rule written before the change still pins the old default until you run `/setup-vstack` again. that run replaces the old defaults it recognizes and keeps any other role whose model differs from the default. to drop a pin it does not recognize, delete that role's line or the file first.

## automations

vstack also ships a dormant [benny automation pack](https://github.com/marvinvista/vstack/tree/main/automations/benny). benny triages slack issue reports, then reproduces and fixes confirmed bugs with real ui evidence. its files are not registered as slash skills.

to set it up, point grok build at [`FOR_AGENTS.md`](https://github.com/marvinvista/vstack/blob/main/automations/benny/FOR_AGENTS.md). setup copies the pack into the target repository at `.cursor/automations/benny/`, enables vstack there for shared skills, and keeps user configuration outside the copied pack. benny runs on grok build automations, so it is grok build-only.

## license

MIT. based on [pstack](https://github.com/cursor/plugins/tree/main/pstack) by [poteto](https://x.com/poteto) (Lauren Tan) from [cursor/plugins](https://github.com/cursor/plugins). the office-hours skill is adapted from [gstack](https://github.com/garrytan/gstack) by Garry Tan. see [LICENSE](./LICENSE).
