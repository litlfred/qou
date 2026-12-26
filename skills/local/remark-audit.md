---
name: remark-audit
roles: [reader, collaborator, owner]
description: >
  qou overlay of the folio-assistant-sci `remark-audit` skill: find remarks
  that hold provable content. Holds only the placement of remarks by chapter,
  the physics-to-category term table and qou's examples.
allowed-tools: Read Grep Glob Bash Agent
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Remark Audit (qou overlay)

**Follow the sci skill first:**
[`folio-assistant-sci/skills/content/folio-paper-adapter/remark-audit.md`](../../folio-assistant-sci/skills/content/folio-paper-adapter/remark-audit.md)
(`skill_fetch("remark-audit")`).
It has the classification, the extraction steps and the report format. This
file holds only what is qou's; where the two differ on a qou rule, this file
wins. Read `content/` in the sci skill as `folio/`.

In qou the interpretation a remark carries is physical: state the proposition
in categorical terms with no physics jargon, and keep the physical
interpretation, examples and simulations in the remark. A glossary remark
(Ch 8, tag `"glossary"`) needs no `interprets`.

```typescript
  label: "rem:crossing-energy-decomposition",
  interprets: "prop:crossing-energy-cosh-sinh",  // ← the formal statement
  title: "Crossing energy decomposes into strong and Coulomb channels",
  uses: ["def:crossing-energy", "def:aether-parameter"],
```

## Where remarks go

> **Chapter placement (`Spine → Задачи → Notes et remarques / Compléments`, owner 2026-12-08):**
> In pure-mathematics chapters and section slices (`Chs 1–7`, `Ch 8 §§8.1–8.6`,
> `Chs 10–11`, `Ch 12 §§12.1–12.47`, `Ch 21` pure-math complexity/bandwidth
> sections, and `App D appendix-surreals`), sink `rem:*` blocks (`0` same-chapter
> math spine dependents) live in the chapter's terminal
> **`Notes et remarques: Notes and Remarks`** (or sub-split
> **`Compléments sur <sujet français accentué>: <locale translation>`**) section
> after **`Задачи: Worked Problems`**, and MUST open paragraph 1 with an explicit
> markdown back-link (`](#thm:...)`) rather than an unanchored deictic (*"above"*,
> *"preceding"*). In physics, phenomenology, and chemistry chapters (`Chs 13–20, 22`)
> and `Ch 9`, remarks remain inline. See `one-voice-style-guide.md` and
> `bun run folio/pipeline/ega-sga-remarks-audit.ts`.

## Physics ↔ category audit

For each remark, check for **ambiguous terms** that conflate physics and
category theory:

| Physics term | Categorical term | Check |
|-------------|-----------------|-------|
| "energy" | Frobenius form value, crossing weight | Is it defined categorically? |
| "particle" | q-harmonic form, knot type | Which definition is referenced? |
| "force" | Skein channel (sym/antisym) | Is the decomposition proved? |
| "time reversal" | Fiber adjoint involution | Is σ² = id proved in Lean? |
| "chirality" | Knot mirror operation σ | Is it Jones polynomial or categorical? |
| "observation" | Morphism O_p on germs | Is the morphism defined? |
| "degeneration" | Frobenius non-degeneracy failure | Is there a formal definition? |
| "classical limit" | q → 1 specialization | Is the limit formalized? |
| "Big Bang" | Initial object? Bundle initial condition? | Is this defined categorically? |
| "heat death" | Terminal object? Cocommutativity? | Is this defined categorically? |
| "virtual particle" | Tower excitation at level A_n | Is the projection formalized? |
| "pair creation" | Exceptional divisor morphism | Is this a defined operation? |

Flag any physics term used without a cross-reference to its categorical
definition. Example: `rem:bar` uses "energy" without a categorical definition,
so it needs a reference to `def:crossing-energy`.
