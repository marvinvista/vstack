## Visual Design Exploration

Skip this whole section when the chosen approach has no user-facing UI.

If the host can generate images, offer 3 visual variants of the chosen approach and wait for the user to pick one. Save approved images under `.vstack/office-hours/designs/`. If image generation is unavailable, use the HTML wireframe below.

## Visual Sketch (UI ideas only)

If the chosen approach involves user-facing UI (screens, pages, forms, dashboards,
or interactive elements), generate a rough wireframe to help the user visualize it.
If the idea is backend-only, infrastructure, or has no UI component — skip this
section silently.

**Step 1: Gather design context**

1. Check if `DESIGN.md` exists in the repo root. If it does, read it for design
   system constraints (colors, typography, spacing, component patterns). Use these
   constraints in the wireframe.
2. Apply core design principles:
   - **Information hierarchy** — what does the user see first, second, third?
   - **Interaction states** — loading, empty, error, success, partial
   - **Edge cases** — what if the name is 47 chars? Zero results? Network fails?
   - **Subtraction default** — "as little design as possible" (Rams). Every element earns its pixels.
   - **Design for trust** — every interface element builds or erodes user trust.

**Step 2: Generate wireframe HTML**

Generate a single-page HTML file with these constraints:
- **Intentionally rough aesthetic** — use system fonts, thin gray borders, no color,
  hand-drawn-style elements. This is a sketch, not a polished mockup.
- Self-contained — no external dependencies, no CDN links, inline CSS only
- Show the core interaction flow (1-3 screens/states max)
- Include realistic placeholder content (not "Lorem ipsum" — use content that
  matches the actual use case)
- Add HTML comments explaining design decisions

Create a private directory for it first:

```bash
mkdir -p .vstack/office-hours/sketches
mktemp -d .vstack/office-hours/sketches/sketch.XXXXXX
```

Write the sketch to `<that directory>/sketch.html`.

**Step 3: Render and capture**

If the host can open a local HTML file and screenshot it, do that at width 1280 and save `sketch.png` next to the HTML. If no renderer is available, show the HTML path and the source, and continue. Never install a browser for this.

**Step 4: Present and iterate**

Show the screenshot or the HTML to the user. Ask: "Does this feel right? Want to iterate on the layout?"

If they want changes, regenerate the HTML with their feedback and re-render.
If they approve or say "good enough," proceed.

**Step 5: Save the sketch**

Copy `sketch.png` (if any) and `sketch.html` to `.vstack/office-hours/<date>-<slug>-sketch.*`.
In "Recommended Approach" add `Wireframe: .vstack/office-hours/<name>`, or `Wireframe: none (<reason>)`.

**Step 6: Outside design voices** (optional)

After the wireframe is approved, offer outside design perspectives:

> Want outside design perspectives on the chosen approach? One independent pass proposes a visual thesis, content plan, and interaction ideas. A second pass proposes an alternative aesthetic direction.
>
> A) Yes — get outside design voices
> B) No — proceed without

If user chooses A, spawn two independent subagents (same model rules as `sections/second-opinion.md`) and wait for both results before synthesis.

1. **Visual thesis prompt:** "For this product approach, provide: a visual thesis (one sentence — mood, material, energy), a content plan (hero → support → detail → CTA), and 2 interaction ideas that change page feel. Apply beautiful defaults: composition-first, brand-first, cardless, poster not document. Be opinionated. End with Recommendation: <direction> because <product-specific reason>." Include the approved product approach and wireframe source.

2. **Aesthetic direction prompt:** "For this product approach, what design direction would you recommend? What aesthetic, typography, and interaction patterns fit? What would make this approach feel inevitable to the user? Be specific — font names, hex colors, spacing values. Do not fall back on these defaults: a cream ground with a high-contrast serif and terracotta accent; near-black with one neon accent and glowing edges; italic accent words inside headlines; numbered 01 / 02 / 03 section labels; tiny tracked monospace labels; pill-shaped buttons. If your first idea is one of these, name it and choose again."

Present the first output under `OUTSIDE VOICE (design sketch):` and the second under `SUBAGENT (design direction):`.
Error handling: all non-blocking. On failure, skip and continue.
