import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.NzImVolumePhaseDeriv
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection

/-!
# `ArgUPhaseBranchSelection`, step 6 of 9: `substrate_meridian_arg_zero`

Split from `QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 substrate_meridian_arg_zero
-/

namespace QOU.QBeta.ArgUPhaseBranchSelection

open Real

/-- **The substrate freezes the phase** (unchanged by the correction). The
substrate meridian coordinate is `u = 2·log q₀`, a nonnegative real for
`q₀ ≥ 1`, so `arg(u) = 0`. -/
theorem substrate_meridian_arg_zero {q₀ : ℝ} (hq : 1 ≤ q₀) :
    Complex.arg ((2 * Real.log q₀ : ℝ) : ℂ) = 0 := by
  apply Complex.arg_ofReal_of_nonneg
  have : (0 : ℝ) ≤ Real.log q₀ := Real.log_nonneg hq
  positivity

end QOU.QBeta.ArgUPhaseBranchSelection
