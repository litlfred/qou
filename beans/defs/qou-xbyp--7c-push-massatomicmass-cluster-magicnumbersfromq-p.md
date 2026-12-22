---
# qou-xbyp
$schema: bean/1.0.0
title: '§7c push: Mass/AtomicMass cluster (MagicNumbersFromQ, PaddedShapeLevelRational, RogersSzegoInhabited, TauQuantumIntegerForm, mass_categorical_descent) to generic R'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-01T23:07:46Z
updated_at: 2026-12-22T22:28:45Z
parent: qou-rtxm
---

## Content-based triage (2026-08-15) — criteria for whoever picks this up

Ran the **canonical folio-assistant checkers** (`wall-side-correct`, `wall-base-ring-minimal`, `q-usage-positivity-implicit` + q-regime detection) over this cluster — the same content-based, chapter-INDEPENDENT trio `q-usage-audit`'s orphan pass uses. **No path heuristics** (§7c: never infer the regime from the lean-tree directory).

`codeℝ` counts ℝ in code with comments/docstrings stripped, so docstring prose is not miscounted as a type. It is a heuristic count: a CANDIDATE is a **lead, not a verdict** — each still needs per-file adjudication (is the statement algebraic yet typed over ℝ?) plus a compile via `scripts/lean-direct-cone.sh`. Do NOT mass-fix from this table.

| file | codeℝ | generic | banner | verdict |
|---|---|---|---|---|
| `MagicNumbersFromQ` | 24 | n | n | **CANDIDATE** — but regimes=[fixed-q0,real-positive] → likely legitimately archimedean (CODATA/mass domain) |
| `PaddedShapeLevelRational` | 17 | n | Y | ℝ-typed **with** §7c banner — adjudicate |
| `RogersSzegoInhabited` | 8 | n | n | **CANDIDATE** |
| `TauQuantumIntegerForm` | 0 | Y | Y | **DONE** — the original #2782 §7c bug; confirmed generic-R, zero code ℝ |
| `mass_categorical_descent` | 9 | n | n | **CANDIDATE** |

⚠ This is the **mass/atomic-mass** domain — the chapter profile expects `real-positive`/`fixed-q0`. A high ℝ count here is *expected and often correct*; this cluster has the highest false-positive risk of the four. Adjudicate against the chapter regime, not the raw count.

## 2026-11-17 — §7c Generic-Ring Mass/AtomicMass Cluster Foundations (`litlfred/qou#8227`)
- Formalized `rogersSzegoStep_at_one`, `rogersSzego_H2_identity`, and `mass_categorical_descent_telescope` over generic `CommRingOps R` (zero `ℝ` occurrences) in `folio/quantum-observable-universe/lean/QOU/Foundations/Zeta4GenericRingPlancherel.lean` (wired into `QOU.lean`, `0` `sorry`, `0` warnings, `0` vacuity advisories, commit `6ea0f626b6fd6e4a73ad6fb742931324e3efe377`, PR [https://github.com/litlfred/qou/pull/8227](https://github.com/litlfred/qou/pull/8227)).
- Kept `status: in-progress` per no-unilateral-closure policy.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed. Non-comment ℝ/Real occurrences on main: MagicNumbersFromQ 27, PaddedShapeLevelRational 15, RogersSzegoInhabited 9, TauQuantumIntegerForm 6. Still ℝ-typed.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.


## 2026-12-15 (thread 'Pinpoint outstanding decay, binding and mass errors', card 3a option B, issue litlfred/qou#14683)
PR #14727: RogersSzegoInhabited and BindingQHermiteOscillator to [CommRing]; base-ring baseline shrunk. PaddedShapeLevelRational: [Field] port compiles but trips base-ring + pre-transcription ratchets; needs the QPartitionCombinatorics bracket restated over a ring first. MagicNumbersFromQ: strict inequalities need an ordered field.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE. Re-measuring on main first.

## 2026-12-22: re-measured on main 63191e01e9
MagicNumbersFromQ, RogersSzegoInhabited and TauQuantumIntegerForm carry no real type in code. mass_categorical_descent generalises to values in any additive commutative monoid; the patch compiles and adds nothing to the base-ring audit (/mnt/project-files/r5-f6a-work/mass-categorical-descent-generic-ring.patch) and waits for an owner card. PaddedShapeLevelRational is the only file left; it needs the ring form of the QPartitionCombinatorics bracket.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)

2026-12-22 (thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE): last file QOU/MassTheory/PaddedShapeLevelRational.lean now has a ring-free core over [CommMonoid M] (weightFactorial, hookWeight, hookWeight_level: [n]! * D = window product * H, no division); the real-valued qDim statements follow from it. Compiles with no output; base-ring audit grew 0; pre-transcription lists nothing new for it. Patch with the mass-descent file: /mnt/project-files/r5-f6a-work/generic-ring-lean.patch. Lean PR waits on an owner card.

2026-12-22: padded shapes and mass descent restated without division (issue #17476).

## 2026-12-22 closed
Merged in PR #17502. PaddedShapeLevelRational, the last file, has a division-free core over a commutative monoid (weightFactorial, hookWeight_level); the real-valued statements follow from it.

## Summary of Changes
PaddedShapeLevelRational, the last file, has a division-free core over a commutative monoid (weightFactorial, hookWeight_level); the real-valued statements follow from it.
