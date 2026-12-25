# Set up vstack

In this page you install the plugin and run your first task. `/setup-vstack` is optional: run it only to pin models, adjust a reasoning budget, or configure a multi-vendor panel.

## Install the plugin

In a Grok Build chat, run:

```text
/add-plugin vstack
```

Grok Build confirms the plugin is installed.

In Claude Code, run `/plugin marketplace add marvinvista/vstack`, then `/plugin install vstack`. Claude Code prefixes plugin commands, so each command in this guide takes a `vstack:` prefix there, such as `/vstack:setup-vstack`, which writes its model rule to `~/.claude/rules/vstack-models.md`. The [Claude Code adapter](../harness/claude-code.md) covers the other differences.

In Codex, from a clone of this repo run `./scripts/install.sh --codex` (or `--all`). Skills install into `~/.agents/skills/`. `$setup-vstack` is optional and writes role preferences into `~/.codex/AGENTS.md`. The [Codex adapter](https://github.com/marvinvista/vstack/blob/main/docs/harness/codex.md) covers the other differences.

In Grok Bot, load the same skills. Subagents omit `model` and inherit the model selected in the parent chat.

## Pick your models

Out of the box every role, including panels and swarm workers, is `inherit-parent`. vstack omits the subagent `model` field, so the subagent inherits the model selected in the parent chat. `auto` means the same thing. Neither is a model slug.

Run `/setup-vstack` only when you want to pin models:

```text
/setup-vstack
```

[`/setup-vstack`](../../skills/setup-vstack/SKILL.md) detects the models you have access to, asks for a reasoning budget, shows you each role (code delegates, judgment, the review panels), and asks what you want. Answer the questions. It writes the harness models rule (`~/.cursor/rules/vstack-models.mdc` on Grok Build; `~/.claude/rules/vstack-models.md` on Claude Code; `## vstack model configuration` in `~/.codex/AGENTS.md` on Codex). Explicit slugs and multi-vendor panels stay supported.

A role with no line in the rule keeps the skill's default. To restore a default, delete that role's line. A rerun of `/setup-vstack` keeps any role whose model differs from the default. When a default changes, a rule written before the change still pins the old default until you run `/setup-vstack` again. That run replaces the old defaults it recognizes, tells you which, and keeps your other choices. To drop a pin it does not recognize, delete that role's line or the file first.

For a panel role the value is a list, and one subagent runs per entry, so the list length sets the panel size. Setup also configures `swarm workers`, the default model for every `/swarm` worker unless a race names a model for each arm.

## Accept the verification offers, or don't

At the end of setup, `/setup-vstack` looks for a way to prove app behavior in your project, either a `verify-*` skill or an existing harness. If it finds neither, it offers once to generate one with [`/create-verification-skill`](../../skills/create-verification-skill/SKILL.md).

Say yes and it writes `.cursor/skills/verify-<app>/`, a project-local skill that teaches agents to drive your app the way a user does. It proves the skill works once before handing it over. Say no and setup moves on. You can run `/create-verification-skill` yourself any time. [Verify and ship](./06-verify-and-ship.md#create-a-project-verification-skill) covers it in depth.

If you're new to vstack, say yes. An agent that can check its own work keeps going until the check passes. An agent that can't hands every result back to you to check by hand. Of everything in this guide, the verification skill pays off the most.

Then setup offers once to generate a formal verification skill with [`/create-formal-verification-skill`](../../skills/create-formal-verification-skill/SKILL.md), unless the project already has one. Tests check the cases someone thought to write. A formal verification skill checks one key property of your code, such as "a job never runs twice at once", in every case within a stated scope. Say yes when your code has concurrency, retries, a state machine, or a parser, where a bug is costly and tests rarely reach the case that breaks. Otherwise say no, and run it later if that changes. [Verify and ship](./06-verify-and-ship.md#prove-a-property-with-a-formal-verification-skill) covers it.

After setup, start a new chat. The model rule applies to new sessions.

## Keep the cost in check

vstack spends extra tokens on subagents and review panels. That's the price of the rigor. To spend fewer:

- Leave roles on `inherit-parent` so they run on the chat's own model.
- Rerun `/setup-vstack` and pick a smaller reasoning budget or cheaper models. A strong model in the main chat with cheaper, faster models in the code roles is a good split.
- Shorten a panel list. Each entry runs one subagent.
- Save `/vstack-mode` for work that needs rigor. A small, obvious edit doesn't.

## Run your first task

Pick something real but small, and describe it the way you'd describe it to a colleague:

```text
/vstack-mode add a --json flag to this command. text output stays byte-identical. verify both.
```

Watch the todo list. Its first items are the matched playbook's steps copied in, the Feature playbook for this prompt.

From here you can type normal follow-ups. To keep `/vstack-mode` on for the whole chat, pick it from the `/` menu with Option+Enter (Mac) or Alt+Enter (Windows) instead of Enter. That makes it a [Custom Mode](https://cursor.com/docs/skills#using-a-skill-as-a-custom-mode), which stays in context on every turn until you exit it. Custom Modes are available in the Agents Window and the CLI. Plain Enter attaches the skill to one message, and it fades as the chat moves on.

Next: [Route work through `/vstack-mode`](./02-vstack-mode.md).
