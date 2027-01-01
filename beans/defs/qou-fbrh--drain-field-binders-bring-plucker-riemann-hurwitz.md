---
# qou-fbrh
$schema: bean/1.0.0
title: Drain the field binders of the Bring, Plücker and Riemann–Hurwitz Lean stack (PR 18168)
status: in-progress
type: task
priority: normal
tags:
    - lean-strangler
    - base-ring
created_at: 2026-12-23T11:15:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg4
---

PR 18168 adds 68 Lean files (BringGenus, Plucker, RiemannHurwitz, BringTritangent*) with field binders: 82 base-ring crossings (67 field-class, 15 field-tactic) and 66 new post-transcription modules.

Probe 2026-12-23: every `[Field X]` replaced by `[CommRing X] [IsDomain X]` and each file compiled against the branch. 67 of 68 fail at the first use of an imported field-bound type: `IsBring k z`, the places `curvePoints k F`, `RatFunc k`, `FiniteDimensional (RatFunc k) F` and the function-field genus all need fields (39 `Field k`, 10 `Field F`, 5 `Field K`, 3 `Field E`, 3 `DivisionRing K`, 1 `Field L`; the tritangent planes divide coordinates of projective points, HDiv K K). The one that compiles, RiemannHurwitz/Signature.lean, has no field binder: its crossing is the ordered-ℚ Hurwitz arithmetic (1 − Σ 1/aᵢ ≥ 1/42 with linarith), which the base-ring skill excludes as an order construct.

## Done when

Each file's field-class and field-tactic counts are lowered where a part can be split off over a commutative ring (for example the Hurwitz arithmetic restated over ℕ with denominators cleared, the valuation lemmas stated for a valued domain), with `--shrink` run after each, and the remaining entries in docs/audits/base-ring-exceptions.json each give the reason the statement needs a field.



## 2026-12-24 05:45Z claimed
Claimed by 'Derive electric charge from braid writhe'.

## 2026-12-24 07:32Z PR 18670: 11 more files
litlfred allowed (card, "Allow the 11 files") the function-field version of Reyes-Carocca's Theorem 2: `BringGenus/CurveOfModel` and `RiemannHurwitz/{KleinQuartic,QuarticCanonical,QuarticCurves,QuarticDifferentials,QuarticFamily,QuarticFlexes,QuarticOrbit,QuarticSymmetricPoints,SymmetricFourAction,TransitiveQuartics}`. Probe over `[CommRing] [IsDomain]`: none compiles.

## 2026-12-24 08:05Z PR 18830: 8 more files
litlfred allowed (card, "Open it, merge when checks pass") the Riemann surface proof of Reyes-Carocca Theorem 2: `RiemannHurwitz/{BringPoints,CanonicalEmbedding,CoordinateDifferential,PlaceOverPoint,QuarticPoints,SeparatingSubfield,SimpleWeights}` (field-bound, stage 4) and `SequenceSpan` (any ring, stage 3).

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-brw5` to nearest legal ancestor `qou-pcit` (`task` cannot have a `task` parent).
