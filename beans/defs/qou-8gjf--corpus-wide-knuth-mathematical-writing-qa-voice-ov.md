---
# qou-8gjf
$schema: bean/1.0.0
title: Corpus-Wide Knuth & Trent Mathematical Writing QA, Voice Overlay (K1-K20), and Authoring Audit Sweep (post folio-assistant-sci#294)
status: todo
type: epic
priority: normal
created_at: 2026-12-10T00:31:49Z
updated_at: 2026-12-22T09:31:04Z
parent: qou-lpep
---

## Deferred Queue Item (DO NOT RUN TODAY — Queued per Owner Directive 2026-12-09)

Run the full Knuth–Larrabee–Roberts (`STAN-CS-88-1193`, `knuth-mathematical-writing`) and companion Trent University (`Trent_University_How_To_Write.pdf`, `trent-mathematical-writing`) mathematical writing QA audit, `knuth` voice overlay (`voice-overlay-knuth`, 20 cited rules `K1`–`K20`), and structured exposition cleanup across **all existing `qou` content blocks** (`folio/quantum-observable-universe/` and companion papers) once `litlfred/folio-assistant-sci#294` merges and is re-pinned into `qou`.

### Upstream Prerequisite (`litlfred/folio-assistant-sci#294`)
1. Merge `litlfred/folio-assistant-sci#294` (`claude/knuth-mathematical-writing-voice-methodology-qa-20261209`, SHA `8e636dc`) — holding L1 entries `library/knuth-larrabee-roberts-1988-mathematical-writing` (corroborated across both MIT CSAIL 119-pp. and TCNJ 118-pp. builds) and `library/trent-university-2003-how-to-write-mathematics` (6 pp., 4 sections + `vfig-p006` Fig. 1A–D), parallel methodologies `knuth-mathematical-writing` and `trent-mathematical-writing`, 8 W3C PROV-O `.prov.jsonld` logs, 20-rule `knuth` voice (`K1`–`K20`), 4 deterministic QA checkers, and 6 `authoring-math` skills — and advance `qou`'s `folio-assistant-sci` mount pin (`index.lock.json` / `node_modules/@litlfred/folio-assistant-sci`).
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
3. **Chapter-Sharded Editorial & Proof-Structure Pass (`authoring-math` Knuth & Trent Skills):**
   - `knuth-mathematical-writing-standard`: `"blah"` formula-skimming pass, explicit 7-class logical-role signposts (`K17`), forward-chained `LHS = … = RHS` equalities (`K18`, eliminating backward equality proofs), dual complementary definitions (`K9`), self-contained theorem statements (`K5`), and direct-subject openings (`K16`, eliminating `"An x is y"` openings).
   - `notation-and-subscript-economy`: drop-and-reindex iterated subsequences, declared embedding identifications, lowercase-to-uppercase bound-matched indexing (`j ∈ [1..J], k ∈ [1..K]`, `K20`), and base-letter decoration caps (`u, v, w` over `v, v^{(1)}, \tilde{v}'`).
   - `lamport-structured-proof-authoring`: low-notation intuition-pump openings, anti-"abracadabra" claim-first subroutine modules (`Claim 1 / 1.1`, `K19`), `<1>1 / <2>1` statement–reason skeletons aligned with Lean `have` trees, and `"clearly"` boundary audits.
   - `mathematical-illustration`: audit multi-morphism quotient/fibration blocks for explicit kernel/coset fiber or commuting diagrams (`trent-mathematical-writing` §6, Fig. 1C–D).
   - `algorithm-and-literate-exposition`: upgrade `algorithm` blocks to bracketed invariant-bearing steps (`A1. [Summary.]`) and psychological exposition order.
   - `mathematical-refereeing-audit`: run 5-gate refereeing pass (boundary cases, Pólya facile-generalization check, citation/novelty boundary, Halmos 4 S's, lexical homonyms).

## Round-3 note 2026-12-15

Content QA epic (Knuth & Trent writing sweep), owner-gated. Not drained in the round-3 sweep, thread "Drain figure and chore backlogs".


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Moved under qou-lpep.
