# vstack in Claude Code

vstack skills use Grok Build names. In Claude Code, read this file once per session, then map each Grok Build name in a skill with the tables below. `<vstack>` means the folder that holds `skills/` and `docs/`. If a Grok Build field has no row, drop it and say so. Never pass a field or value the tool schema rejects.

## Tools

| Grok Build | Claude Code |
| --- | --- |
| `Task` | `Agent` |
| `AskQuestion` | `AskUserQuestion`. In `-p` mode it is absent, so ask in plain text. |
| Open a todolist, or copy steps into the todolist tool | Use `TodoWrite` if the session offers it. Otherwise keep the list in your reply and update it at each phase. |
| Run another vstack skill (`/name` or "the **name** skill") | `Read` `<vstack>/skills/<name>/SKILL.md` and follow it. The `Skill` tool refuses most vstack skills. When you tell the user to type it, write `/vstack:<name>`. |
| `Grep`, `Glob` | `Bash` with `rg` when the session has no `Grep` or `Glob`. |

## Subagent fields

| Grok Build | Claude Code |
| --- | --- |
| `subagent_type: generalPurpose` | `subagent_type: "general-purpose"` |
| `vstack-agent`, `comment-sicko` | `vstack:vstack-agent`, `vstack:comment-sicko` |
| The `model:` line in `vstack-agent`'s file | It is `inherit`. Omit `model` on every `Agent` call that spawns `vstack:vstack-agent` unless the role rule pins a Claude family slug, mapped with the Models table. Never pass a Grok Build slug to the API. |
| `readonly: true` | `subagent_type: "Explore"`. It keeps `Bash`, so the brief also says "do not edit files", and you check `git status` afterward. |
| `readonly: false` | `general-purpose`. It keeps the session's MCP servers. |
| `environment: "cloud"` | `isolation: "worktree"`. Name the branch or commit the worker checks out. |
| `environment: "local"` | Omit. |
| `cloud_base_branch: <b>` | Tell the worker to check out `<b>` first. |
| `run_in_background: true` | Omit. Subagents run in the background by default and notify you when they finish. |
| `resume` | Spawn a new agent and paste the earlier result into its brief. |
| `file_attachments` | List the paths in the brief. |

## Models

| Grok Build | Claude Code |
| --- | --- |
| `inherit-parent`, `auto`, or `inherit` (vstack defaults) | Omit `model` so the agent runs on the session Claude model. |
| `gpt-*` / Astra slugs, including a leftover older default pin | Omit `model` (`inherit-parent`) so the agent runs on the session Claude model, and say so. |
| `claude-<family>-<version>-<effort>[-fast]`, such as `claude-opus-5-5-xhigh` | `model: "opus"` and `effort: "xhigh"`. `model` takes only `opus`, `sonnet`, `haiku`, `fable`. Drop `-fast`. |
| A `gemini-*` or other non-Claude slug | Omit `model` so the agent runs on the session model, and say so. |
| A missing role line | Use `inherit-parent`: omit `model`. |
| The `vstack-models.mdc` rule, `~/.cursor/rules/vstack-models.mdc` | `~/.claude/rules/vstack-models.md`. Claude Code loads it into every new session, so its role lines are already in context. If they are not, read the file. If the file or the role's line is missing, use `inherit-parent`. |
| A role value `<model> <effort>`, such as `opus high` | `model: "opus"` and `effort: "high"`. |

## setup-vstack

Claude Code loads every `.md` file in `~/.claude/rules/` into each new session, so `setup-vstack` writes its rule there. Follow its steps with these changes:

- Detect. The detected models are the `model` values that the `Agent` tool schema lists, each with an effort from its `effort` values. Write a real model as `<model> <effort>`, such as `opus xhigh`. The effort is the last token, so the budget step works as written.
- Defaults. The skill default for every role is `inherit-parent`. Map leftover Astra pins with the rows above. Older Claude/Gemini/Fable defaults, if still present in a rule, also become `inherit-parent` unless the user explicitly kept a Claude family slug.
- Write. Write `~/.claude/rules/vstack-models.md` with no frontmatter, then the comment lines, the `# budget` line, and one line per role from step 5 (defaults are `inherit-parent`). Overwrite the whole file. Never put the role lines in `CLAUDE.md` or `AGENTS.md`.

## Paths

| Grok Build | Claude Code |
| --- | --- |
| `.cursor/skills/`, `~/.cursor/skills/` | `.claude/skills/`, `~/.claude/skills/` |
| `~/.cursor/plugins/`, `.cursor-plugin/plugin.json` | `~/.claude/plugins/`, `.claude-plugin/plugin.json` |
| `.cursor/rules/*.mdc`, always-applied rules | `CLAUDE.md`, or `AGENTS.md` when no `CLAUDE.md` exists. Claude Code never reads `.mdc` files. The model rule is the exception. See Models. |
| `https://github.com/marvinvista/vstack/blob/main/<path>` | `<vstack>/<path>` when that file exists. The plugin ships the skills, `docs/guide/`, and `README.md`. Read the local copy and never fetch it. Give the user the URL when they need a link. |
| Transcripts in `~/.cursor/projects/<slug>/agent-transcripts/` | `~/.claude/projects/<slug>/<session>.jsonl`. The slug is the workspace path with each `/` and `.` changed to `-`, so `/Users/you/proj` is `-Users-you-proj`. The newest `.jsonl` directly in that folder is the current session. Its `<session>/subagents/` folder holds subagent transcripts. Read only this workspace's folder. |

## Grok Build-only features

Claude Code has no Grok Build Automations, Bugbot, Grok Build cloud agents, or built-in PR tool. When a step needs one, put one line in your reply, `Skipped in Claude Code: <step>. <reason>.`, then go on to the next step. Do not stop, ask, or retry. When a later step needs what the skipped step made, such as a URL or a key, leave a placeholder and name it in the line.

| Grok Build | Claude Code |
| --- | --- |
| Grok Build Automations: routines, `update_state` routine calls, `api2.cursor.sh/automations` webhooks, routine wakes, and `SendToUser` secret requests | Skip with the line. |
| Bugbot | Bugbot comments on a GitHub PR are ordinary review threads, so triage them with the forge command that the step gives. Skip a step that starts, waits for, or configures Bugbot when the PR has no Bugbot check or comment. |
| Grok Build cloud agents | `environment: "cloud"` maps to a worktree, as in Subagent fields. Skip a step that needs the cloud agent itself, such as its dashboard status or its own machine. |
| A built-in PR tool | Use the forge command that the step gives, such as `gh pr create`. That is not a skip, so write no line. |
