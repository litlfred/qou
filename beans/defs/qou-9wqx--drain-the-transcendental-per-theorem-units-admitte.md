---
# qou-9wqx
$schema: bean/1.0.0
title: Drain the transcendental per-theorem units admitted from origin/main
status: completed
type: task
priority: normal
tags:
    - transcendental
    - strangler
created_at: 2026-12-11T20:19:06Z
updated_at: 2026-12-26T17:01:00Z
parent: qou-tnz0
---

Owner card tap 2026-12-11, verbatim option "Admit, tracked (Recommended)" (docs/coordination/owner-rulings.md, row 2026-12-11 transcendental per-theorem): the per-theorem debt units in QOU/Transcendental/ modules that moved in from origin/main are admitted, tracked by this drain work item; the admitted list only shrinks afterwards.

Measured 2026-12-11 on claude/zealous-hamilton-52mnnf (python3 scripts/transcendental-per-theorem-audit.py --check): 40 GREW, of which 38 modules (294 debt units) are already GREW on the merged origin/main parent 9b7e8d1a299 and are no larger here, so they came in from main. Two GREW modules were grown on this branch and are NOT covered: BringsSurface/BringHasseLocalZeta (7 -> 9, commit 39ae054e513) and MassTheory/PhiQConvergence/QuantumDilogMultipliable (0 -> 3, commit 0d107ebab9d).

Admission status: transcendental-per-theorem-audit.py has no admit mode (only --write, which absorbs everything, and --shrink on origin/main, which never absorbs growth). The admission needs a sanctioned mechanism (e.g. an --admit-moved like coev-routing-audit.py) before the baseline takes these entries.

Drain: per module, move algebraic lemmas to Core over a commutative ring (export the old names), re-prove convenience proofs algebraically, keep one `Archimedean step: T1|T2|T3 <decl>` (qou-lean-rules §7e, strangler-guard). Lower the baseline with --shrink after each drop.

Modules (current debt, path under folio/quantum-observable-universe/lean/):
- QOU/Transcendental/Audit/OldVolumeCarriersRefuted.lean: 1 (baseline 0)
- QOU/Transcendental/BraidKnotOctonion/PLSampleGeom.lean: 15 (baseline 14)
- QOU/Transcendental/BraidKnotOctonion/TwistFillingNZ.lean: 31 (baseline 0)
- QOU/Transcendental/BringsSurface/WeilZeta.lean: 5 (baseline 0)
- QOU/Transcendental/Core/BlochDefectJetTaylor.lean: 8 (baseline 0)
- QOU/Transcendental/Core/GeometricSeriesLocatedCut.lean: 1 (baseline 0)
- QOU/Transcendental/Core/InvSquareRateLocatedCut.lean: 1 (baseline 0)
- QOU/Transcendental/Core/PolylogBernoulliCoeff.lean: 3 (baseline 0)
- QOU/Transcendental/Core/PolylogLocatedCut.lean: 12 (baseline 0)
- QOU/Transcendental/FluidDynamics/LambCalculusArchimedean.lean: 1 (baseline 0)
- QOU/Transcendental/FluidDynamics/levi_growth_trichotomy.lean: 3 (baseline 0)
- QOU/Transcendental/FluidDynamics/levi_pair_channel_branch_b.lean: 3 (baseline 0)
- QOU/Transcendental/HeckeTemperleyLieb/BarWeightFamily.lean: 1 (baseline 0)
- QOU/Transcendental/MassTheory/BringDegenerationVanishingPeriods.lean: 3 (baseline 0)
- QOU/Transcendental/MassTheory/BringS4FamilyVanishingPeriods.lean: 2 (baseline 0)
- QOU/Transcendental/MassTheory/CoordinationBulkCriterion.lean: 3 (baseline 0)
- QOU/Transcendental/MassTheory/HadronicMassData.lean: 4 (baseline 0)
- QOU/Transcendental/MassTheory/MTower/NamedChoiceAttackN18N25Real.lean: 5 (baseline 0)
- QOU/Transcendental/MassTheory/MaxContactHasBulk.lean: 3 (baseline 0)
- QOU/Transcendental/MassTheory/PhiKohnoNormalisation.lean: 2 (baseline 0)
- QOU/Transcendental/MassTheory/QWalkBesselAlgebra.lean: 2 (baseline 0)
- QOU/Transcendental/MassTheory/SlotRealEvaluation.lean: 4 (baseline 0)
- QOU/Transcendental/MassTheory/SurfaceExponentIsDimension.lean: 5 (baseline 0)
- QOU/Transcendental/MathlibExt/Polylog/Basic.lean: 38 (baseline 0)
- QOU/Transcendental/MathlibExt/Polylog/BernoulliJet.lean: 26 (baseline 0)
- QOU/Transcendental/MathlibExt/Polylog/Clausen.lean: 25 (baseline 0)
- QOU/Transcendental/MathlibExt/Polylog/ClausenHorn.lean: 28 (baseline 0)
- QOU/Transcendental/MathlibExt/RothAuxiliaryInt.lean: 4 (baseline 0)
- QOU/Transcendental/MathlibExt/RothSiegelBound.lean: 10 (baseline 0)
- QOU/Transcendental/StandardModel/OneLoopEdgeLattice.lean: 2 (baseline 0)
- QOU/Transcendental/Zeta/ArchimedeanExpCut.lean: 2 (baseline 0)
- QOU/Transcendental/Zeta/CarlsonTheorem.lean: 16 (baseline 0)
- QOU/Transcendental/Zeta/GammaMultiplication.lean: 11 (baseline 0)
- QOU/Transcendental/Zeta/HasseConvergence.lean: 13 (baseline 0)
- QOU/Transcendental/Zeta/HasseFractionalDividedPower.lean: 7 (baseline 0)
- QOU/Transcendental/Zeta/KloostermanSelbergDual.lean: 2 (baseline 0)
- QOU/Transcendental/Zeta/SpectralLinearIndependence.lean: 1 (baseline 0)
- QOU/Transcendental/Zeta/WeilPositivity.lean: 5 (baseline 0)



## 2026-12-24 06:35Z claimed
Claimed by 'Prove cited formal-group results in Lean' (06:30Z refill).

## 2026-12-24

Measured on main a48d465dbc: 37 of the 38 files above are at 0. The last one, `BraidKnotOctonion/PLSampleGeom.lean` (2), is at 0 in https://github.com/litlfred/qou/pull/18765: distinctness of the sampled vertices now holds over ordered commutative Q-algebras with a floor, from the injectivity of the half-open edges. Done when that pull request merges.

Not in this bean: 83 other files are above the baseline on main (BostConnes, Kesten, TypeThree, LatticeGreen, PrincipalBundle, Tauberian and others).

Claude, thread "Prove cited formal-group results in Lean", session_01Qmmkt822gyrRKyTarTKy9o.



## 2026-12-24 07:30Z
On main, 37 of 38 files are already at 0. The last one, PLSampleGeom (2), is at 0 in litlfred/qou#18765, which is with the merge steward. Close when it merges.

## 2026-12-26

PR #18765 merged on 2026-12-24. On main `python3 scripts/transcendental-per-theorem-audit.py --check` reports debt 2820 against the baseline 2820, grew 0. Completed.



## 2026-12-26 17:01Z closed
litlfred/qou#18765 merged on 12-24. On today's main the per-theorem debt check reports no growth above the baseline.
