---
# qou-8gjf
title: Corpus-Wide Knuth Mathematical Writing QA, Voice Overlay, and Authoring Audit Sweep (post folio-assistant-sci#294)
status: todo
type: epic
priority: normal
created_at: 2026-12-10T00:31:49Z
updated_at: 2026-12-10T00:31:49Z
parent: qou-5vkl
---

## Deferred Queue Item (DO NOT RUN TODAY — Queued per Owner Directive 2026-12-09)

Run the full Knuth–Larrabee–Roberts (`STAN-CS-88-1193`) mathematical writing QA audit, `knuth` voice overlay (`voice-overlay-knuth`), and structured exposition cleanup across **all existing `qou` content blocks** (`folio/quantum-observable-universe/` and companion papers) once `litlfred/folio-assistant-sci#294` merges and is re-pinned into `qou`.

### Upstream Prerequisite (`litlfred/folio-assistant-sci#294`)
1. Merge `litlfred/folio-assistant-sci#294` (`claude/knuth-mathematical-writing-voice-methodology-qa-20261209`, SHA `5f6cbb9`) and advance `qou`'s `folio-assistant-sci` mount pin (`index.lock.json` / `node_modules/@litlfred/folio-assistant-sci`).
2. Activate `"knuth"` alongside `"milnor"` in `voices.active` (`["milnor", "knuth"]`) once the initial baseline sweep is triaged so new PRs hold the bar without turning existing chapters red mid-flight.

### Corpus-Wide Sweep Workplan (Shard by Chapter Across `folio/quantum-observable-universe/` + Companion Papers)
1. **Mechanical 4-Criterion Sweep (`pipeline/qa-checkers-knuth.ts`):**
   - Run `bun run folio-assistant-sci/pipeline/qa-checkers-knuth.ts folio/` across all existing `.md` blocks to enumerate and drain every hit on:
     - `knuth-no-adjacent-formulas` (§1.1: `$S_q$, $q < p$` -> `$S_q$, where $q < p$`)
     - `knuth-no-logic-shorthand-in-prose` (§1.3: bare `⇒, ∀, ∃, ∋` or `\Rightarrow, \forall, \exists, \ni` outside TeX math)
     - `knuth-that-clause-hygiene` (§1.8 & §1.23: `"We have that"`, `"because of the fact that"`, and ungrammatical `let:` / `define:` / `of:` / `by:` colons before displays)
     - `knuth-subscript-depth-budget` (§1.15 & §20: 3rd-level nested subscripts/superscripts `_{..._{..._{...}}}` flattened via `notation-and-subscript-economy`)
2. **Mechanical `voice-knuth` Pattern & Orthography Sweep (`skills/voices/knuth/voice.json`):**
   - Drain sentence-initial inline math symbols (`K2`), dangling `"the following"` lead-ins (`K4`), CS orthography typos, and hyphenated `non-negative` / `non-zero` -> `nonnegative` / `nonzero` (`K13`).
3. **Chapter-Sharded Editorial & Proof-Structure Pass (`authoring-math` Knuth Skills):**
   - `knuth-mathematical-writing-standard`: `"blah"` formula-skimming pass, dual complementary definitions (`K9`), self-contained theorem statements (`K5`), and direct-subject openings (`K16`, eliminating `"An x is y"` openings).
   - `lamport-structured-proof-authoring`: audit multi-branch proofs and `"clearly"` transitions against `<1>1 / <2>1` statement–reason skeletons and Lean `have` trees.
   - `algorithm-and-literate-exposition`: upgrade `algorithm` blocks to bracketed invariant-bearing steps (`A1. [Summary.]`) and psychological exposition order.
   - `mathematical-refereeing-audit`: run 5-gate refereeing pass (boundary cases, Pólya facile-generalization check, citation/novelty boundary, Halmos 4 S's, lexical homonyms).
