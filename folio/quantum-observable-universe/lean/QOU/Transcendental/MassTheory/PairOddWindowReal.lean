import QOU.MassTheory.PairOddWindow
import QOU.Transcendental.MassTheory.PairOddBoundReal

/-!
# QOU.Transcendental.MassTheory.PairOddWindowReal — `Real.sqrt` Window Wrapper

Instantiates `pair42_all_odd_fail_algebraic_window` from `QOU/MassTheory/PairOddWindow.lean`
with `s19 = Real.sqrt 19`.
-/

namespace QOU.Mass.PairOddWindow

open QOU.Mass.PairCharsTL6 QOU.Mass.BondCubicTL6

/-- For real `q > 1` with `(√19 − 3)/2 ≤ (q − q⁻¹)² ≤ √3 − 1`, `tr(P · B^{k+1}) < 0` for every
even `k`. -/
theorem pair42_all_odd_fail_window (q : ℝ) (hq : 1 < q)
    (hlo : (Real.sqrt 19 - 3) / 2 ≤ (q - q⁻¹) ^ 2) (_hhi : (q - q⁻¹) ^ 2 ≤ Real.sqrt 3 - 1)
    {k : ℕ} (he : Even k) :
    Matrix.trace (pairPrefix q q⁻¹ * bondS6D2 q q⁻¹ ^ (k + 1)) < 0 :=
  pair42_all_odd_fail_algebraic_window q (Real.sqrt 19) hq (Real.sqrt_nonneg 19)
    (Real.sq_sqrt (by norm_num)) hlo he

end QOU.Mass.PairOddWindow
