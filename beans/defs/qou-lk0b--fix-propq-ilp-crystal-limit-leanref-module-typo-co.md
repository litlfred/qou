---
# qou-lk0b
$schema: bean/1.0.0
title: "Fix prop:q-ilp-crystal-limit lean.ref module typo (ConfinementConeILP -> ConfinementILPPartition)"
status: todo
type: bug
priority: normal
parent: qou-5vkl
tags:
  - stabilization
  - result-completeness
  - lean-equivalence
targets:
  - "prop:q-ilp-crystal-limit"
created_at: 2026-12-30T01:22:00Z
updated_at: 2026-12-30T01:22:00Z
---

## Defect & Evidence (surfaced during S6 Wave-3 cold `proof-narrative-lean-equiv` review, `origin/main @ 6e5cfaac6633`)

In `folio/quantum-observable-universe/quantum-networks-and-entanglement/q-ilp-crystal-limit.ts`:
- Line 5 sets `lean: { ref: "qou:QOU.PreTranscription.ConfinementConeILP.partitionFn_ground_state", validation: "leanok" }`.
- `resolveCanonicalFormal` matches the module prefix `QOU.PreTranscription.ConfinementConeILP` to `folio/quantum-observable-universe/lean/QOU/PreTranscription/ConfinementConeILP.lean`, which does **not** contain `partitionFn_ground_state` (so `extractTheoremStatement` fails to extract `lean_statement`, leaving only a 3-key `md,ts,lean` hash against the wrong file).
- As `q-ilp-crystal-limit.ts:15` (`authorNotes`) itself notes, `coeff_partitionFn`, `coeff_partitionFn_eq_zero`, and `partitionFn_ground_state` live in `folio/quantum-observable-universe/lean/QOU/PreTranscription/ConfinementILPPartition.lean` (`namespace QOU.PreTranscription.ConfinementILPPartition`).
- Check also whether `q-ilp-crystal-limit.md` asserts all three properties (`coeff_partitionFn`, `coeff_partitionFn_eq_zero`, and `partitionFn_ground_state`) so the updated `lean.ref` points to a single bundled theorem if multiple clauses are stated in `.md`.

## Done when
- [ ] `folio/quantum-observable-universe/quantum-networks-and-entanglement/q-ilp-crystal-limit.ts` updates `lean.ref` from `ConfinementConeILP` to `QOU.PreTranscription.ConfinementILPPartition` (bundling `coeff_partitionFn` / `coeff_partitionFn_eq_zero` / `partitionFn_ground_state` if `.md` states all of them) and refreshes `.jsonld`.
- [ ] `prop:q-ilp-crystal-limit` populates all 4 `field_hash` keys (`md,ts,lean,lean_statement`) and passes a cold independent 3-round-trip `proof-narrative-lean-equiv` review.
