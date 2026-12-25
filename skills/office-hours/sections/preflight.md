## Phase 1 Preflight: Project Context & Prior Learnings

Load this section during Phase 1 to gather project context and check prior office-hours work before Phase 2.

## Project context (preflight)

Before asking any clarifying questions, load structured context for this project from files already in the repo and from `.vstack/office-hours/`. Skip questions whose answers are already present; ground recommendations in what you actually read.

Create the directory if needed:

```bash
mkdir -p .vstack/office-hours
```

Then read, when they exist:

- Product / goals: `README.md`, `CLAUDE.md`, `AGENTS.md`, `TODOS.md`, `DESIGN.md`
- Prior office-hours docs: `.vstack/office-hours/*-design-*.md` and `.vstack/office-hours/*-memo-*.md` (newest first, up to 3)
- Builder profile: `.vstack/office-hours/builder-profile.jsonl`
- Preferences: `.vstack/office-hours/preferences.json`

**How to use this context:**
- If the product docs name the value prop, target user, or stage, do not re-ask.
- If goals list active goals, frame recommendations against them.
- If a prior design or memo names a scope or architecture choice, flag if this plan contradicts it.
- If a user-stated preference appears in prior docs ("tends to over-engineer security"), surface it when relevant.
- Treat recent local context as a pointer to verify rather than a standalone fact.
- If a source is missing, treat that section as cold; ask the user.

## Prior Learnings

Search prior office-hours docs in this project for patterns that apply. If `.vstack/office-hours/preferences.json` has `"cross_project_learnings": true`, also search sibling project copies the user names; never scan unrelated home directories.

If the preference is unset (first time), ask:

> This skill can search learnings from your other projects on this machine to find
> patterns that might apply here. This stays local (no data leaves your machine).
> Recommended for solo developers. Skip if you work on multiple client codebases
> where cross-contamination would be a concern.

Options:
- A) Enable cross-project learnings (recommended)
- B) Keep learnings project-scoped only

Write the choice to `.vstack/office-hours/preferences.json`.

If learnings are found, incorporate them into your analysis. When a finding
matches a past learning, display:

**"Prior learning applied: [key] (confidence N/10, from [date])"**

This makes the compounding visible. The user should see that later sessions get
smarter on their codebase over time.

### Phase 2.5: Related Design Doc Lookup

After the first Phase 2 answer, extract 3-5 significant keywords from the user's problem statement and grep across design docs:

```bash
mkdir -p .vstack/office-hours
setopt +o nomatch 2>/dev/null || true  # zsh compat
grep -li "<keyword1>\|<keyword2>\|<keyword3>" .vstack/office-hours/*-design-*.md 2>/dev/null || true
```

If matches are found, read the matching design docs, summarize the overlap, and ask whether to build on the prior design or start fresh.
