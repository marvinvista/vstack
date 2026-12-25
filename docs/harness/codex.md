# vstack in Codex

vstack skills use Grok Build names. In Codex, read this file once per session, then map each Grok Build name in a skill with the tables below. `<vstack>` means the folder that holds `skills/` and `docs/` (the clone, or the install root under `~/.agents/skills/` when skills were installed flat). If a Grok Build field has no row, drop it and say so. Never pass a field or value the tool schema rejects.

## Skills discovery

| Grok Build | Codex |
| --- | --- |
| Plugin skills under the installed plugin's `skills/` | User skills in `~/.agents/skills/<name>/`, or repo skills in `.agents/skills/<name>/`. Each skill is its own folder with a `SKILL.md` that has `name` and `description` frontmatter. |
| Slash command `/name` | Explicit `$name` / `/skills`, or let Codex pick the skill from its name and description. |
| Run another vstack skill (`/name` or "the **name** skill") | `Read` `<vstack>/skills/<name>/SKILL.md` (or `~/.agents/skills/<name>/SKILL.md` when installed flat) and follow it. When you tell the user to type it, write `$name` or the skill name. |

Install with [`scripts/install.sh --codex`](../../scripts/install.sh) from this repository. Copy mode installs each `skills/<name>/` into `~/.agents/skills/<name>/` and copies `agents/` plus this adapter into `~/.codex/vstack/` so `~/.codex/AGENTS.md` points only at paths under `~/.codex/vstack/` (safe if the clone moves). Pass `--link` to symlink those paths to a live checkout instead.

## Tools

| Grok Build | Codex |
| --- | --- |
| `Task` | Prefer Codex multi-agent / subagent delegation when the session exposes it. Otherwise run the brief yourself in sequence, and say so once. |
| `AskQuestion` | Ask in plain text with numbered options. |
| Open a todolist, or copy steps into the todolist tool | Keep a numbered checklist in your reply and update it at each phase. |
| `Grep`, `Glob` | Shell `rg` / filesystem search when no dedicated tool exists. |

## Subagent fields

| Grok Build | Codex |
| --- | --- |
| `subagent_type: generalPurpose` | A general Codex subagent when available; otherwise continue in the parent thread. |
| `vstack-agent`, `comment-sicko` | There is no Grok Build-style `agents/` registry. Read `<vstack>/agents/vstack-agent.md` or `comment-sicko.md` and follow that file as the brief for a delegated run (or for yourself when running sequentially). |
| The `model:` line in `vstack-agent`'s file | It is `inherit`. Stay on the session model unless the role rule pins a slug Codex can run. |
| `readonly: true` | Do not edit files. Prefer a read-only exploration pass; check `git status` afterward. |
| `readonly: false` | Normal write-capable run. |
| `environment: "cloud"` | Skip with the Grok Build-only line below unless the operator already gave a worktree or remote machine. |
| `environment: "local"` | Omit. |
| `cloud_base_branch: <b>` | Tell the worker to check out `<b>` first when a worktree exists. |
| `run_in_background: true` | Omit. Run sequentially or use whatever background support Codex exposes; do not invent one. |
| `resume` | Start a new brief and paste the earlier result into it. |
| `file_attachments` | List the paths in the brief. |

## Models

| Grok Build | Codex |
| --- | --- |
| `inherit-parent`, `auto`, or `inherit` (vstack defaults) | Omit; stay on the session model. |
| A pinned `gpt-*` Astra slug, or a leftover older default | Prefer the matching Codex Astra model with the pinned effort and speed when the session exposes those knobs. If the slug is rejected, omit `model`. |
| `claude-<family>-<version>-<effort>[-fast]`, `gemini-*`, `grok-*`, other Grok Build slugs | Use the closest model the Codex session offers. If none match, omit and stay on the session model, and say so. |
| The `vstack-models.mdc` rule, `~/.cursor/rules/vstack-models.mdc` | Role preferences live in `~/.codex/AGENTS.md` and/or the repo `AGENTS.md`, under a clearly marked `## vstack model configuration` section (same role lines as setup writes for Grok Build, without `.mdc` frontmatter). If that section is missing, use `inherit-parent`. |

## setup-vstack

`/setup-vstack` (or `$setup-vstack`) configures per-role models. In Codex, follow its steps with these changes:

- Detect. List the model ids this Codex session can use. Never write a slug you have not confirmed.
- Write. Append or replace a `## vstack model configuration` section in `~/.codex/AGENTS.md` (user-wide) with the comment lines, the `# budget` line, and one line per role from setup's step 5. Overwrite that section only; leave the rest of `AGENTS.md` alone. Optionally mirror the same section into the repo `AGENTS.md` when the operator wants project-local overrides. Never write `.mdc` files for Codex.

## Paths

| Grok Build | Codex |
| --- | --- |
| `.cursor/skills/`, `~/.cursor/skills/` | `.agents/skills/`, `~/.agents/skills/` |
| `~/.cursor/plugins/`, `.cursor-plugin/plugin.json` | No Grok Build plugin install. Skills live under `~/.agents/skills/`. After `scripts/install.sh --codex`, agents and this adapter also live under `~/.codex/vstack/` (self-contained copy mode). |
| `.cursor/rules/*.mdc`, always-applied rules | `AGENTS.md` (repo) and `~/.codex/AGENTS.md` (user). Codex never reads `.mdc` files. |
| `https://github.com/marvinvista/vstack/blob/main/<path>` | `<vstack>/<path>` when that file exists. Read the local copy and never fetch it. Give the user the URL when they need a link. |
| Transcripts in `~/.cursor/projects/<slug>/agent-transcripts/` | Codex session logs under `~/.codex/` when present. Read only this workspace's session. |

## Grok Build-only features

Codex has no Bugbot, Grok Build Custom Modes, Grok Build Automations, Grok Build cloud agents, or Grok Build built-in PR tool. When a step needs one, put one line in your reply, `Skipped in Codex: <step>. <reason>.`, then go on to the next step. Do not stop, ask, or retry. When a later step needs what the skipped step made, such as a URL or a key, leave a placeholder and name it in the line.

| Grok Build | Codex |
| --- | --- |
| Grok Build Automations: routines, webhooks, `SendToUser` secret requests | Skip with the line. |
| Bugbot | Treat Bugbot PR comments as ordinary review threads when they exist. Skip steps that start, wait for, or configure Bugbot. |
| Custom Modes | Skip with the line. Tell the user to invoke `$vstack-mode` (or `/vstack-mode`) at the start of a task instead. |
| Grok Build cloud agents | Skip a step that needs the cloud agent itself. |
| A built-in PR tool | Use `gh` or the forge CLI the step already names. That is not a skip, so write no line. |
