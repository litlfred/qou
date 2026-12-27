---
$schema: folio-memory/v1
id: v4-24-0-module-moves-notation-tokens-authoring-traps-v4-24-0-md
label: trap
summary: "v4.24.0 module moves + notation tokens → `authoring-traps-v4-24-0.md`"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`Mathlib.Data.Matrix.Notation` and `Mathlib.Data.Matrix.Kronecker` do not exist
(→ `Mathlib.LinearAlgebra.Matrix.*`); `Mathlib.Algebra.BigOperators.Ring` is a
directory (→ `.Ring.Finset`); `Finset.sum_powerset_card` does not exist (→
`Finset.sum_powerset`). Symptom is identical to a cache miss — check the
mathlib **source** tree before diagnosing the cache. `₊`/`₋` are notation
tokens under `Mathlib.Tactic`; rename such binders. `ring` needs a *commutative*
ring: over `[Ring A]` it fails on mere associativity with the misleading
`ring_nf made no progress` — use explicit `mul_assoc` (or `noncomm_ring`).

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
