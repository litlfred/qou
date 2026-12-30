---
# qou-lk0b
$schema: bean/1.0.0
title: "Fix prop:q-ilp-crystal-limit lean.ref module typo (ConfinementConeILP -> ConfinementILPPartition)"
status: completed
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
updated_at: 2026-12-30T17:35:00Z
---

## Defect & Evidence (surfaced during S6 Wave-3 cold `proof-narrative-lean-equiv` review, `origin/main @ 6e5cfaac6633`)

In `folio/quantum-observable-universe/quantum-networks-and-entanglement/q-ilp-crystal-limit.ts`:
- Line 5 sets `lean: { ref: "qou:QOU.PreTranscription.ConfinementConeILP.partitionFn_ground_state", validation: "leanok" }`.
- `resolveCanonicalFormal` matches the module prefix `QOU.PreTranscription.ConfinementConeILP` to `folio/quantum-observable-universe/lean/QOU/PreTranscription/ConfinementConeILP.lean`, which does **not** contain `partitionFn_ground_state` (so `extractTheoremStatement` fails to extract `lean_statement`, leaving only a 3-key `md,ts,lean` hash against the wrong file).
- As `q-ilp-crystal-limit.ts:15` (`authorNotes`) itself notes, `coeff_partitionFn`, `coeff_partitionFn_eq_zero`, and `partitionFn_ground_state` live in `folio/quantum-observable-universe/lean/QOU/PreTranscription/ConfinementILPPartition.lean` (`namespace QOU.PreTranscription.ConfinementILPPartition`).
- Check also whether `q-ilp-crystal-limit.md` asserts all three properties (`coeff_partitionFn`, `coeff_partitionFn_eq_zero`, and `partitionFn_ground_state`) so the updated `lean.ref` points to a single bundled theorem if multiple clauses are stated in `.md`.

## Done when
- [x] `folio/quantum-observable-universe/quantum-networks-and-entanglement/q-ilp-crystal-limit.ts` updates `lean.ref` from `ConfinementConeILP` to `QOU.PreTranscription.ConfinementILPPartition` (bundling `coeff_partitionFn` / `coeff_partitionFn_eq_zero` / `partitionFn_ground_state` if `.md` states all of them) and refreshes `.jsonld`.
- [x] `prop:q-ilp-crystal-limit` populates all 4 `field_hash` keys (`md,ts,lean,lean_statement`) and passes a cold independent 3-round-trip `proof-narrative-lean-equiv` review.

## Progress (`2026-12-30T11:35Z` — Owner Card `A2` Approved, Ready PR `#21721` Opened + Post-`#21658` Follow-Up Pre-Approved)
- Owner approved Card `A2` (`2026-12-30 ~11:28Z`, Options 1 & 2).
- **Option 1 (Opened Now):** Ready PR **[`#21721`](https://github.com/litlfred/qou/pull/21721)** (`Refs #21720` / `Closes #21720` for `qou-lk0b`, branch `claude/lk0b-rlct-repair-stale-lean-refs-2026-12-30` @ `0d1eac0e1edc8854efb280e61099b35e2f77a3a4` against `origin/main @ 1416b836a58`, labeled `ready-to-merge`, **`9/9 PASS`** on `merge-guard.ts`), repairing `prop:q-ilp-crystal-limit` (`qou-lk0b`), all 6 disjoint Tier-`(a)`/`(b)`/`(c)` stale `lean.ref` propositions, and 4 Tier-`(d)` sidecar-only propositions.
- **Option 2 (Pre-Approved Post-`#21658` Trigger):** Immediately after overlapping PR **`#21658`** merges onto `main`, open the pre-approved follow-up Ready PR promoting the remaining 2 Tier-`(d)` sidecar-only propositions (`two-component-seifert-orbital-and-spin-stats` and `qbeta-convention-d-bar-parity`) into `folio/quantum-observable-universe/lean/` library modules and updating their `.ts` `lean.ref` fields.

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21721` (`34f8f16e5db`, `dd20bb615c9`, owner card `A2` `2026-12-30 11:28Z`): fixed `prop:q-ilp-crystal-limit` `lean.ref` to `QOU.PreTranscription.ConfinementILPPartition` bundled package theorem, refreshed `.jsonld`, and recorded cold 4-key `proof-narrative-lean-equiv: pass` attestation.
