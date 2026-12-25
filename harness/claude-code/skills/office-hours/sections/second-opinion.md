The user already answered the Phase 3.5 question in SKILL.md with A. Skip asking again and continue from "If A".

## Phase 3.5: Cross-Model Second Opinion (optional)

Ask (regardless of whether a second model is available):

> Want a second opinion from an independent AI perspective? It will review your problem statement, key answers, premises, and any landscape findings from this session without having seen this conversation — it gets a structured summary. Usually takes 2-5 minutes.
> A) Yes, get a second opinion
> B) No, proceed to alternatives

If B: skip Phase 3.5 entirely. Remember that the second opinion did NOT run (affects design doc, founder signals, and Phase 4 below).

**If A: Run an independent cold read.**

1. Assemble a structured context block from Phases 1-3:
   - Mode (Startup or Builder)
   - Problem statement (from Phase 1)
   - Key answers from Phase 2A/2B (summarize each Q&A in 1-2 sentences, include verbatim user quotes)
   - Landscape findings (from Phase 2.75, if search was run)
   - Agreed premises (from Phase 3)
   - Codebase context (project name, languages, recent activity)

   Named customers and prices stay out of this block. Use roles or initials.

2. Write the assembled prompt to a private temp file. Never interpolate user text into shell source.

**Startup mode instructions:** "You are an independent technical advisor reading a transcript of a startup brainstorming session. [CONTEXT BLOCK HERE]. Your job: 1) What is the STRONGEST version of what this person is trying to build? Steelman it in 2-3 sentences. 2) What is the ONE thing from their answers that reveals the most about what they should actually build? Quote it and explain why. 3) If any agreed premise looks wrong, name it and what evidence would prove you right (or state none if the premises hold). 4) If you had 48 hours and one engineer to build a prototype, what would you build? Be specific — tech stack, features, what you'd skip. Be direct. Be terse. No preamble."

**Builder mode instructions:** "You are an independent technical advisor reading a transcript of a builder brainstorming session. [CONTEXT BLOCK HERE]. Your job: 1) What is the COOLEST version of this they haven't considered? 2) What's the ONE thing from their answers that reveals what excites them most? Quote it. 3) What existing open source project or tool gets them 50% of the way there — and what's the 50% they'd need to build? 4) If you had a weekend to build this, what would you build first? Be specific. Be direct. No preamble."

3. **Spawn a fresh subagent** that has not seen this conversation. Prefer the judgment model from the vstack models rule (`~/.cursor/rules/vstack-models.mdc`; Claude Code: `~/.claude/rules/vstack-models.md`; Codex: `## vstack model configuration` in `~/.codex/AGENTS.md`). Default: `inherit-parent`. An `auto` or `inherit-parent` entry is the parent model, so omit `model`. If the Task tool rejects a slug, omit `model`, and say so.

   Give the subagent only the prepared prompt file path and the mode-appropriate instructions. Tell it not to edit files. Wait for it to finish before continuing (`run_in_background: false` when the host supports that). A launch receipt means it went background: await its completion notice.

   If the host cannot spawn a subagent, read [`../interrogate/SKILL.md`](../../interrogate/SKILL.md) only if a design or plan already exists to break; otherwise run the same cold-read prompt yourself in a fresh scratch, label it as same-session, and weigh agreement accordingly. Same-session agreement is weaker than an independent model.

   Present findings under a `SECOND OPINION (<model or subagent>):` header. Show the full response. Do not truncate or summarize.

   If the subagent fails or times out: "Second opinion unavailable. Continuing to Phase 4."

**Error handling:** All errors are non-blocking — second opinion is a quality enhancement, not a prerequisite.

4. **Presentation:**

```
SECOND OPINION (<model or subagent>):
════════════════════════════════════════════════════════════
<full output, verbatim — do not truncate or summarize>
════════════════════════════════════════════════════════════
```

5. **Cross-model synthesis:** After presenting the second opinion output, provide 3-5 bullet synthesis:
   - Where this session agrees with the second opinion
   - Where this session disagrees and why
   - Whether the challenged premise changes the recommendation

6. **Premise revision check:** If the second opinion challenged an agreed premise, ask:

> The second opinion challenged premise #{N}: "{premise text}". Their argument: "{reasoning}".
> A) Revise this premise based on the second opinion
> B) Keep the original premise — proceed to alternatives

If A: revise the premise and note the revision. If B: proceed (and note that the user defended this premise with reasoning — this is a founder signal if they articulate WHY they disagree, not just dismiss).
