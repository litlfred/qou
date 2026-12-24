import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring.HasDerivAtReDeformedVEnvelope
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned
import QOU.Transcendental.Nuclear.FiveTwoBranchPinned.LogSumAEqLog
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.FiveTwoEnvelopeWiring

/-!
# `FiveTwoEnvelopeWiring`, step 8 of 10: `dVdy_eq_zero_iff_exp`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dVdy_eq_zero_iff_exp
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex QOU.MathlibExt


/-- **`∂V/∂y = 0` reduces to the deformed saddle equation.**

`dVdy = 0` says `log[(1−y)(1−x·y)(1−y/x)] = 2 log(−y)`; exponentiating and
clearing `x` gives `x·y² = (1−y)(1−x·y)(x−y)`, which
`deformed_saddle_iff_curve` identifies with the curve. Stated at the level of
the exponentiated identity, which is where the branch choice stops mattering. -/
theorem dVdy_eq_zero_iff_exp {x y : ℂ} (hy : y ≠ 0) :
    dVdy x y = 0 ↔
      Complex.log (1 - y) + Complex.log (1 - x * y) + Complex.log (1 - y / x)
        = 2 * Complex.log (-y) := by
  unfold dVdy
  rw [div_eq_zero_iff]
  constructor
  · rintro (h | h)
    · linear_combination -h
    · exact absurd h hy
  · intro h
    left
    linear_combination -h


end QOU.QBeta.FiveTwoDeformedSaddle
