---
name: setup-vstack
description: Optional. Pin models per role, adjust a reasoning budget, or configure a multi-vendor panel. Detects your available models and writes an always-applied rule that overrides the skill defaults. Use for /setup-vstack, "configure vstack models", "vstack budget", or changing vstack's model choices.
---

# Setup vstack

In Claude Code, read [the Claude Code adapter](../../docs/harness/claude-code.md) once per session before you follow this skill. It maps the Grok Build names in vstack skills to Claude Code.

`/setup-vstack` is optional. Out of the box every role uses `inherit-parent`: omit `model` on subagent spawns so each subagent inherits the model selected in the parent chat. Run this skill only when you want to pin specific models, adjust a reasoning budget, or configure a multi-vendor panel.

When you do run it, configure which model each vstack role uses. On Grok Build, write `~/.cursor/rules/vstack-models.mdc`. On Claude Code, write `~/.claude/rules/vstack-models.md`. On Codex, write a `## vstack model configuration` section in `~/.codex/AGENTS.md`. On Grok Bot, omit `model` the same way unless a written rule pins a slug the session can pass. See step 5 and the harness adapters under `docs/harness/`.

## Steps

### 1. Detect available models

Enumerate the model slugs you can pass to a `Task` subagent (or the harness equivalent) in this session. That is the dependable source. If the harness also exposes a models API or CLI that lists the user's entitled models, prefer it for completeness. If you cannot detect any, ask the user to paste the slugs they have access to. Never write a real slug you have not confirmed is available. The aliases `inherit-parent` and `auto` are always valid even though they are not detected slugs.

### 2. Load current state

The default role-to-model mapping is the rule shape shown in step 5 below. Read the harness rule if it exists:

- Grok Build: `~/.cursor/rules/vstack-models.mdc`
- Claude Code: `~/.claude/rules/vstack-models.md`
- Codex: the `## vstack model configuration` section in `~/.codex/AGENTS.md`

Treat its `# budget` line and its role values as the current choices. Otherwise start from the step 5 defaults. A line whose role is not in step 5, such as `hardest tasks`, `architect runners`, `reflect tooling`, or `why investigators`, is from a retired role. Drop it.

A rule without the `# defaults: 5` line comes from an older setup. Before step 3, replace these values with `inherit-parent` (tell the user which you replaced):

- Any `gpt-6.3-astra-high-fast` or `gpt-6.3-astra` entry in a step 5 role (the previous skill default), including three-seat Astra panel lists
- If the rule also lacks `# defaults: 4`: any `claude-opus-*`, `claude-fable-*`, or `gemini-*` entry in a step 5 role, and panel lists that were multi-vendor Claude/Gemini/Fable defaults
- A `# budget: unlimited` line becomes `large`

Every other value is the user's choice and stays, including every `inherit-parent` or `auto` value and any family the user pinned. Tell the user which values you replaced.

### 3. Budget, map, and confirm

**(a) Ask for a budget.** Prefer AskQuestion over free text (Claude Code / Codex: ask in plain text with numbered options). Offer these three options with these exact labels, and name the current budget when the rule records one. With no rule, say that `large` matches the skill defaults. `inherit-parent` and `auto` ignore the budget.

- `large — high reasoning`
- `medium — medium reasoning`
- `small — low reasoning`

**(b) Apply it.** Build the working table from the skill defaults (`inherit-parent` for every role), and on a re-run keep any role you changed by family, list, or alias (`inherit-parent`, `auto`). Each pinned slug has a target effort moved by the budget on the ladder `xhigh` > `high` > `medium` > `low`. `large` keeps a pinned slug at `high` when that effort slug exists. `medium` lowers one step; `small` lowers two. If a lower effort slug is not in the detected set, keep the current slug and mark that the budget could not lower that seat. `inherit-parent` and `auto` do not change.

**(c) Show the roles and confirm.** Show every role with its model, marking any real slug not in the detected set as needing a choice. Also list each line step 2 dropped. Ask whether to accept as-is or change specific roles, offering the detected models plus `inherit-parent` and `auto` (both mean: this role runs on the parent chat model). Prefer AskQuestion over free text (Claude Code / Codex: plain numbered options). For panel roles (arena runners, interrogate reviewers) the value is a list, and one subagent runs per entry, alias entries included, so the list length sets the count. With the `inherit-parent` default, a single-model panel is valid: list `inherit-parent` once per seat if you want fan-out, or keep one entry. `arena cross-judge pool` is also a list; Arena runs one judge. With an `inherit-parent` pool, a fresh `inherit-parent` judge is valid. Multi-vendor panels remain supported when the user configures them; Arena then prefers a cross-vendor judge. `swarm workers` is the default model for every worker unless a race or comparison assigns another model per arm.

### 4. Validate

Every real slug written must be in the detected set. `inherit-parent` and `auto` always pass. If a chosen real slug is not available, stop and ask again. If the harness rejects a pinned slug, fall back to the next available alias of that family, then omit `model`, and say so.

### 5. Write the rule

Write the role mapping for the current harness, then stop. Do not write every harness at once unless the user asked to configure more than one.

- **Grok Build:** Write `~/.cursor/rules/vstack-models.mdc` with `alwaysApply: true`, the `# defaults: 5` line, a `# budget` line with the chosen label and the effort that label names, and one line per role, using the same labels vstack-mode uses. Overwrite the whole file so re-runs stay idempotent.
- **Claude Code:** Follow [the Claude Code adapter](../../docs/harness/claude-code.md#setup-vstack). Write `~/.claude/rules/vstack-models.md` (no frontmatter) with the same comment, budget, and role lines.
- **Codex:** Follow [the Codex adapter](https://github.com/marvinvista/vstack/blob/main/docs/harness/codex.md#setup-vstack). Replace or append a `## vstack model configuration` section in `~/.codex/AGENTS.md` with the same comment, budget, and role lines (no `.mdc` frontmatter).

Grok Build shape:

```
---
description: vstack per-role model choices (overrides skill defaults)
alwaysApply: true
---
# vstack model configuration. One line per role. Delete a line to fall back to the skill default.
# `inherit-parent` or `auto` as a value: the role runs on the parent chat model (omit Task `model`). Alias entries in a panel list still count toward its fan-out.
# defaults: 5
# budget: large (high)
feature, refactoring: inherit-parent
bug-fix: inherit-parent
perf-issue: inherit-parent
hillclimb: inherit-parent
judgment and prose: inherit-parent
arena runners: inherit-parent, inherit-parent, inherit-parent
arena cross-judge pool: inherit-parent
swarm workers: inherit-parent
interrogate reviewers: inherit-parent, inherit-parent, inherit-parent
```

### 6. Confirm

Tell the user the rule was written and that it applies to new sessions. Re-running this skill updates it.

### 7. Offer a verification skill (optional)

Check whether the project has a way to drive the real app for proof (a `verify-*` skill, or an existing harness). If not, offer once: "want a project-local verification skill, so agents can drive the app the way a user does and prove changes work? I can generate one with /create-verification-skill." On yes, invoke `/create-verification-skill` (resolves wherever vstack is installed: workspace, user, or plugin). On no, move on without pushing.

### 8. Offer a formal verification skill (optional)

Check whether the project already has a formal verification skill (a project skill that runs a model checker, a proof, or another verifier against the code). If not, offer once: "want a formal verification skill, so agents can prove a key property of your code holds in every case in scope, not only the cases tests reach? I can generate one with /create-formal-verification-skill." On yes, invoke `/create-formal-verification-skill` (resolves wherever vstack is installed: workspace, user, or plugin). On no, move on without pushing.
