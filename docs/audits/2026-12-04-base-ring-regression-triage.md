# Base-ring regression triage (2026-12-04)

Bean `qou-8318` (§7c, owner ruling 2026-11-27: restate over units `q : Rˣ`,
smallest files first, held by a shrink-only check). Strangler hub thread
"Keep every strangler closed", sibling S-BR.

## Result

`python3 scripts/base-ring-audit.py --check` on main `d30ea6682` (2026-12-04 15:24 UTC)
read **528 NEW + 16 GREW, 17 STALE** against a 1253-file baseline (the 806 in
the brief was measured on `673c10b84`; main has moved). The check was already red
when the baseline was last shrunk (`80f557eae`, 2026-11-28: 250 findings on
that tree), so nothing has held the line since the day after it was written.

| bucket | files | what happens |
|---|---|---|
| left the transcendental baseline (dk7p emptied it on 2026-12-01) | 79 | admitted by `--shrink`, as the script was designed: newly in scope, not newly written. Still drain work. |
| existed on 2026-11-28 with no markers, gained markers since | 164 | restate over a ring |
| created after 2026-11-28 | 285 | restate over a ring |
| of the 462 left after the admit, typed ℝ/ℂ or binding `RCLike` | 46 | routed to the transcendental-boundary thread, not moved here |
| of the 462, purely algebraic (generic `[Field K]` / `field_simp`) | 416 | restate over `[CommRing R]` with unit hypotheses, batch per directory |

Remaining after this PR: baseline 1318 files (1253 − 14 gone + 79 admitted),
698 (file, class) findings in 462 files.

## Checker noise

The 2026-08-10 noise measurement is about the TypeScript `wall-base-ring-minimal`
checker (bare `⁻¹`, narrow archimedean regex). Neither defect is in this script:
it counts only field binders and `field_simp`, never `⁻¹` or `ℚ`. One latent
defect was found and fixed: a Lean char literal `'"'` would open a fake string
and hide the code after it. No file in the tree hits it today. `--selftest`
now pins the scanner on seven fixtures and fails without the fix.

No rebaselining: the only baseline change is `--shrink` (17 stale entries
dropped, 79 admissions).

## Directory batches (`--triage`)

```
directory                                 ring bound markers
QOU/MassTheory                              68     8     372
QOU/Nuclear                                 57     6     314
HeckeTemperleyLieb                          40     3     144
QOU/Observations                            37     3     170
MathlibExt                                  35     3     219
QOU/BraidsAndKnots                          31     4     140
QOU/FluidDynamics                           26     2      86
BraidKnotOctonion                           22     2      93
QOU/BringsSurface                           10     8      44
QOU/Core                                    16     0     271
QOU/StandardModel                           13     3     107
QOU/Confinement                             10     2      53
QCalculus                                   10     1      30
QOU/GrobnerShirshov                          9     1      24
CompactQuantumMetrics                        9     0      33
QOU/EightfoldWay                             6     0      54
QOU/LiftingDescent                           5     0      10
QOU/DiscussionReview                         3     0       9
QOU/GaussManin                               3     0       5
QOU/InformationTheory                        2     0      18
ToricConicOpt                                2     0      20
QOU/Electromagnetism                         1     0       2
QOU/Gravity                                  1     0       4
total: 416 to restate over a ring, 46 typed ℝ/ℂ (route to the boundary thread)
```

## Literature

The rule is Mathlib's own house style: state a lemma at the weakest typeclass
that admits it, and use `IsUnit x` / `Rˣ` rather than a field when only some
elements need inverses (Mathlib `Mathlib/Algebra/Group/Units`, `Mathlib/RingTheory/Localization`).
Clearing denominators over a commutative ring is the standard route
(Atiyah–Macdonald, Ch. 3, rings of fractions).

## Typed ℝ/ℂ: route to the transcendental-boundary thread (46)

- `BraidKnotOctonion/ShapeParameter.lean` {'field-tactic': 1}
- `BraidKnotOctonion/Topology/PL/SignedIntersection.lean` {'field-tactic': 3}
- `HeckeTemperleyLieb/QHeatKernelRate.lean` {'field-class': 1, 'field-tactic': 1}
- `HeckeTemperleyLieb/RTL/JonesWenzl.lean` {'field-class': 1, 'field-tactic': 4}
- `HeckeTemperleyLieb/RTL/JonesWenzlTL.lean` {'field-class': 1}
- `MathlibExt/HodgeTheory/EquivariantPolarisedPlane.lean` {'field-tactic': 6}
- `MathlibExt/QPochhammerTheta.lean` {'field-class': 3}
- `MathlibExt/VanDerPutReversatPureModules.lean` {'field-tactic': 1}
- `QCalculus/BraidKnot/TowerRatioSign.lean` {'field-class': 1}
- `QOU/BraidsAndKnots/BraidDispersion.lean` {'field-class': 2, 'field-tactic': 3}
- `QOU/BraidsAndKnots/BraidMechanics.lean` {'field-class': 1, 'field-tactic': 5}
- `QOU/BraidsAndKnots/ChiralTwistTransfer.lean` {'field-tactic': 2}
- `QOU/BraidsAndKnots/eigenvalue_product_expansion.lean` {'field-class': 6, 'field-tactic': 2}
- `QOU/BringsSurface/BringBraidIcosahedral.lean` {'field-class': 1}
- `QOU/BringsSurface/BringSchurNoGo.lean` {'field-class': 3, 'field-tactic': 3}
- `QOU/BringsSurface/GlobalSymmetrizer.lean` {'field-class': 1}
- `QOU/BringsSurface/GluedBallFacts.lean` {'field-tactic': 4}
- `QOU/BringsSurface/GluedSphereKnotsTransfer.lean` {'field-class': 2, 'field-tactic': 4}
- `QOU/BringsSurface/HermitianSquarePositivity.lean` {'field-tactic': 2}
- `QOU/BringsSurface/SeminormalHermitian.lean` {'field-tactic': 2}
- `QOU/BringsSurface/TraceRelaxation.lean` {'field-tactic': 1}
- `QOU/Confinement/CollisionSDPStructure.lean` {'field-class': 4}
- `QOU/Confinement/PimsnerPopaGap.lean` {'field-tactic': 9}
- `QOU/FluidDynamics/HeckeMultispeciesLift.lean` {'field-tactic': 3}
- `QOU/FluidDynamics/HeckeStochasticTick.lean` {'field-tactic': 11}
- `QOU/GrobnerShirshov/HeckeGS.lean` {'field-class': 1}
- `QOU/MassTheory/BondChannelTzParity.lean` {'field-class': 1, 'field-tactic': 6}
- `QOU/MassTheory/MTower/Cushion.lean` {'field-tactic': 2}
- `QOU/MassTheory/MTower/CushionDrives.lean` {'field-tactic': 5}
- `QOU/MassTheory/MTower/FaceTerms.lean` {'field-class': 3}
- `QOU/MassTheory/MTower/HalfCrossing.lean` {'field-class': 1, 'field-tactic': 2}
- `QOU/MassTheory/MTower/InversionDual.lean` {'field-tactic': 1}
- `QOU/MassTheory/MTower/Links12.lean` {'field-class': 1, 'field-tactic': 3}
- `QOU/MassTheory/ReviewSalvage/TLMonomialLogAdditivityH3.lean` {'field-tactic': 4}
- `QOU/Nuclear/ChargeSectorLogEnergy.lean` {'field-tactic': 2}
- `QOU/Nuclear/ClosedShellOscillatorIdentity.lean` {'field-tactic': 4}
- `QOU/Nuclear/CoulombCellGammaGammaVertex.lean` {'field-class': 1}
- `QOU/Nuclear/FccContinuumPressureRadius.lean` {'field-tactic': 4}
- `QOU/Nuclear/QTetFccDeficitClosedForm.lean` {'field-class': 1, 'field-tactic': 10}
- `QOU/Nuclear/TowerDissipativeReadings.lean` {'field-tactic': 3}
- `QOU/Observations/BraneTowerResolvent.lean` {'field-tactic': 1}
- `QOU/Observations/QCltMarkovCumulantBound.lean` {'field-class': 3}
- `QOU/Observations/QCltMarkovJonesRootPath.lean` {'field-tactic': 7}
- `QOU/StandardModel/ElectroweakSweedlerScaleAndRGThresholds.lean` {'field-class': 16, 'field-tactic': 6}
- `QOU/StandardModel/ElectroweakVevGaps.lean` {'field-class': 4, 'field-tactic': 3}
- `QOU/StandardModel/PhotonDiscussionChecks.lean` {'field-class': 3, 'field-tactic': 4}
