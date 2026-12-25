---
name: deslop
description: Clean AI slop from the current branch or staged diff before commit. Strips narration comments, defensive fallbacks that violate boundary discipline, dead code, debug logs, unrequested style churn, over-engineered single-caller wrappers, and unused imports/vars without changing intended behavior. Use for /deslop, "deslop this", or pre-commit cleanup.
---

# Deslop

Clean AI-generated slop from the diff you are about to commit. Scope is the current branch against its merge base with the default branch, plus the staged/unstaged working tree, unless the user names a tighter range.

## Focus Areas

- Narration comments, section banners, and commented-out corpses inconsistent with local style
- Defensive checks, try/catch, or fallbacks on trusted internal paths that violate boundary discipline
- Casts to `any` / type escapes used only to bypass the type checker
- Dead code, unused imports/variables, and debug logs (`console.log`, leftover `dbg!`, temporary prints)
- Over-engineered single-caller wrappers and layers that exist only to look structured
- Unrequested style churn unrelated to the change (renames, formatting sweeps, import reshuffles)
- Deeply nested control flow that should be early returns

## Guardrails

- Keep intended behavior unchanged unless fixing a clear bug you can show.
- Prefer minimal, focused edits over broad rewrites.
- Do not expand scope into drive-by refactors the user did not ask for.
- After edits, re-read the diff and confirm nothing load-bearing was removed.
- Keep the final summary concise (1-3 sentences): what you stripped and what you left.

## Harness notes

This skill ships in vstack. Invoke it as `/deslop`, `$deslop`, or `/vstack:deslop` depending on the harness.
