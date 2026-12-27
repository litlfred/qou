---
$schema: folio-memory/v1
id: the-honest-dispositions-when-a-proof-will-not-close
label: stable
summary: "the honest dispositions when a proof will not close"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Exactly three (AGENTS.md §1a / §"Strict Lean Discipline"): **prove it**;
**queue it** — the *real* proposition with `sorry` + `-- Ref: [key]` matching
`folio/schema/references.ts`; **demote it** — a `conjecture`, or a
content-bearing conditional class carrying the *hypotheses*. Banned: `: True :=
trivial` in any declaration kind (incl. `def`-disguised), tautologies,
`native_decide` over an unproved structural claim, an `axiom`/`class`
substituting for a proof. Otherwise `beans create "GAP: …" --type task`.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-stable.md` (owner card "Traps and stable facts only")._
