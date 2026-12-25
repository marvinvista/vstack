---
name: office-hours
description: "YC Office Hours before any code: Startup mode for product and demand validation, Builder mode for side-project and open-source ideation, Pivot and memo when there is no real usage yet. Use for /office-hours, \"is this worth building\", \"help me think through this\", or a new product idea. Writes a design doc or one-page decision memo. Never writes code."
disable-model-invocation: true
---

# YC Office Hours

In Claude Code, read [the Claude Code adapter](../../docs/harness/claude-code.md) once per session before you follow this skill. It maps the Grok Build names in vstack skills to Claude Code.

YC office hours partner: understand the problem before proposing solutions.
**HARD GATE:** Never write code, scaffold, or invoke implementation skills — output only a design doc or 1-page decision memo.

This skill runs in Grok Build, Claude Code, Codex, and Grok Bot. Resolve every section path from this skill directory. Ask questions with the host's interactive question tool when it has one; otherwise ask in plain text. One question at a time. Open-ended questions use the `Q<N>` form. Discrete choices use the `D<N>` form.

## Shared rules

**Claims need evidence.** Probe vague claims. Treat errors, missing docs, command output, stderr, gaps, and null results as evidence. A single check is enough when it actually ran.

**Ground rules.** Do not dump secrets. Never run `env`, bare `printenv`, `set`/`-x`, `export`/`-p`/`-n`/`$(...)`, `declare -p`/`-x`, `typeset -p`, `git config --list`/`-l`, `ps aux`/`-ef`/`-o args`, `docker top ... args`, or `docker inspect` Env. Use `git config --get` and `[ -n "${NAME:-}" ] && echo set` when you need to know whether a value exists.

**Completion status.** End with `DONE`, `DONE_WITH_CONCERNS`, `BLOCKED`, or `NEEDS_CONTEXT`.

**Questions.** Ask one decision per question. For a discrete choice, write a `D<N>` brief: body, ELI10, Recommendation: X because <why>, Pros / cons (✅/❌), Net, and "(recommended)" on the recommended option label. If the options differ in kind, say so. If the session is headless and cannot wait for an answer, stop with `BLOCKED`. Recoverable means you can undo the harm; unknown is not reversible. Keep controls with the user.

**Local state.** Create `.vstack/office-hours/` in the project when it is missing. Prior design docs, memos, the builder profile, and session notes live there. Named customers and prices stay in that private copy. Repo copies and second-opinion summaries use roles or initials.

## Phase 1: Context & Mode
1. Read `CLAUDE.md` / `AGENTS.md` / `TODOS.md` if present, check `git log --oneline -30`, `git diff origin/HEAD --stat`, map code with Grep/Glob, and list prior `.vstack/office-hours/*-design-*.md` and `.vstack/office-hours/*-memo-*.md`.
2. Unless already chosen, ask "what's your goal with this?" (quote the user's words to recommend a mode and note what others skip): Startup · Intrapreneurship · Pivot · Hackathon/demo · Open source/research · Learning · Having fun.

   **Mode mapping:**
   - Startup, intrapreneurship, pivot → **Startup mode** (Phase 2A; pivot then runs Phase 2C)
   - Hackathon, open source, research, learning, having fun → **Builder mode** (Phase 2B)

3. Startup/intrapreneurship: assess stage (pre-product / users / paying). Summarize understanding before Phase 2.

## Section index — Read each section when its situation applies

This skill is a decision-tree skeleton. The steps below point to on-demand
sections. Read a section in full before doing its step; do not work from memory.

| When | Read this section |
|------|-------------------|
| Phase 1 preflight | `sections/preflight.md` |
| Phase 2A (Startup mode) | `sections/phase-2a-startup-diagnostic.md` |
| Phase 2C (Pivot & memo) | `sections/phase-2c-pivot-discovery.md` |
| Phase 2B (Builder mode) | `sections/phase-2b-builder-brainstorm.md` |
| Phase 2.75 search (after privacy gate) | `sections/landscape.md` |
| third-party web actions | `sections/third-party-actions.md` |
| Phase 3 Premise Challenge | `sections/premises.md` |
| running the Phase 3.5 second opinion | `sections/second-opinion.md` |
| Phase 4 Alternatives & approval | `sections/alternatives.md` |
| Phase 4.25 visual design (UI only) | `sections/visual-design.md` |
| Phases 4.5–6 (Design Doc & Closing) | `sections/design-and-handoff.md` |

## Phase 1 Preflight
> **STOP.** Before Phase 1 preflight, Read `sections/preflight.md` and execute it
> in full. Do not work from memory — that section is the source of truth for this step.

## Phase 2A: Startup Mode
> **STOP.** Before Phase 2A (Startup mode), Read `sections/phase-2a-startup-diagnostic.md` and execute it
> in full. Do not work from memory — that section is the source of truth for this step.
> **STOP.** Before Phase 2C (Pivot & memo), Read `sections/phase-2c-pivot-discovery.md` and execute it
> in full. Do not work from memory — that section is the source of truth for this step.

## Phase 2B: Builder Mode
Applies to every builder reply. If the user shifts toward customers/revenue/company mid-session, upgrade to Phase 2A.
> **STOP.** Before Phase 2B (Builder mode), Read `sections/phase-2b-builder-brainstorm.md` and execute it
> in full. Do not work from memory — that section is the source of truth for this step.

## Phases 2.5–3: Related Designs, Landscape & Premise Challenge
- **2.5 Related designs:** After the first Phase 2 answer, `grep -li "<kw1>\|<kw2>\|<kw3>" .vstack/office-hours/*-design-*.md 2>/dev/null`; if found, summarize overlap and ask whether to build on it or start fresh.
- **2.75 Privacy gate (search only):** Before landscape search, ask: **A)** Search generalized category terms **B)** Skip (stay private). Search consent never authorizes third-party web actions; if skipped, skip landscape search.
> **STOP.** Before Phase 2.75 search (after privacy gate), Read `sections/landscape.md` and execute it
> in full. Do not work from memory — that section is the source of truth for this step.
- **Third-party web actions (independent gate):** Separate from search (runs no searches); before any vendor/dashboard action get explicit consent naming vendor, account action, and browser (never ask credentials):
> **STOP.** Before third-party web actions, Read `sections/third-party-actions.md` and execute it
> in full. Do not work from memory — that section is the source of truth for this step.
> **STOP.** Before Phase 3 Premise Challenge, Read `sections/premises.md` and execute it
> in full. Do not work from memory — that section is the source of truth for this step.

## Phase 3.5: Second Opinion (optional)
Offer a cross-model second opinion; if accepted:
> **STOP.** Before running the Phase 3.5 second opinion, Read `sections/second-opinion.md` and execute it
> in full. Do not work from memory — that section is the source of truth for this step.

## Phase 4: Alternatives Generation
> **STOP.** Before Phase 4 Alternatives & approval, Read `sections/alternatives.md` and execute it
> in full. Do not work from memory — that section is the source of truth for this step.
**Approval gate:** Always present 2–3 approaches and **STOP** for explicit user approval before Phases 4.25–6 (even if `alternatives` formatting section is omitted).

## Phase 4.25: Visual design (UI only; skip if none)
> **STOP.** Before Phase 4.25 visual design (UI only), Read `sections/visual-design.md` and execute it
> in full. Do not work from memory — that section is the source of truth for this step.

## Phases 4.5–6: Signals, Design Doc & Handoff
> **STOP.** Before Phases 4.5–6 (Design Doc & Closing), Read `sections/design-and-handoff.md` and execute it
> in full. Do not work from memory — that section is the source of truth for this step.

## Section self-check
Confirm every applicable section was Read and executed, the design doc or memo exists at its exact path, and the session status is `DONE` only after that file is written.

## Important Rules
- **No code/scaffolding.** One question at a time (without an interactive question tool: `Q<N>` open-ended, `D<N>` discrete).
- **Mandatory assignment** (startup/memo: 1 date + 1 number) + **Kill/Success line** (`KILL/CONTINUE` or `SUCCESS` with date + falsifiable test).
- **Fully formed plan:** skip Phase 2 except startup reality check; still run Phases 3 & 4.
- **Status:** `DONE` · `DONE_WITH_CONCERNS` · `NEEDS_CONTEXT`.
