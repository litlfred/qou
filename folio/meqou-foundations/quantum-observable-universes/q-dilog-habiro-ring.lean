import QOU.Core.ConcaveHermiteHadamardStagedCut

/-!
Sibling Lean file for [`rem:q-dilog-habiro-ring`](q-dilog-habiro-ring.md).

The ordered-field Hermite–Hadamard prefix telescoping (`hermiteHadamard_prefixSum_bounds`),
multi-window linear-combination squeeze (`scLinearComb_squeeze` unifying `figureEightWeights` and
`borromeanWeights` with zero turning-point split), and rational `StagedCut` constructor
(`mkSCVolumeStagedCut`) live in
[`QOU.Core.ConcaveHermiteHadamardStagedCut`](../../quantum-observable-universe/lean/QOU/Core/ConcaveHermiteHadamardStagedCut.lean),
with the unit-circle Schwarz–Christoffel chord-density specialisation in
[`QOU.Knot.SchwarzChristoffelVolumeSqueeze`](../../quantum-observable-universe/lean/QOU/Transcendental/BraidKnotOctonion/SchwarzChristoffelVolumeSqueeze.lean).

-- Ref: [leitner2026] rem:q-dilog-habiro-ring — content block
-/

set_option autoImplicit false
