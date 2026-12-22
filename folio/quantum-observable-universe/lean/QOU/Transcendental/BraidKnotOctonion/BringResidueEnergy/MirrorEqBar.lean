import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# `BringResidueEnergy`, step 1 of 10: `mirror_eq_bar`

Split from `QOU.Transcendental.BraidKnotOctonion.BringResidueEnergy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 mirror_eq_bar
-/

namespace QOU.MassTheory.BringResidueEnergy
open Real

/-- The real Markov value of the convolution-flow letter `σ^t` at the bridge. -/
noncomputable def mu (q wS wA t : ℝ) : ℝ := q ^ t * wS + q ^ (-t) * cos (π * t) * wA

/-- **Orientation reversal is the bar involution**: `μ_q(−t) = μ_{q⁻¹}(t)`. -/
theorem mirror_eq_bar (q wS wA t : ℝ) (hq : 0 < q) : mu q wS wA (-t) = mu q⁻¹ wS wA t := by
  unfold mu
  rw [neg_neg, Real.inv_rpow hq.le, Real.inv_rpow hq.le, Real.rpow_neg hq.le, inv_inv, mul_neg,
    cos_neg]
end QOU.MassTheory.BringResidueEnergy
