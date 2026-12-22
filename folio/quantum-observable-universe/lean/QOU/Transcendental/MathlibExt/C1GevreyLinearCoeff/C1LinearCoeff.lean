import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff.LinearCoeffTendsto
import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff

/-!
# `C1GevreyLinearCoeff`, step 9 of 11: `c1_linear_coeff`

Split from `QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 c1_linear_coeff
-/

namespace C1GevreyLinearCoeff

open Filter Topology Real

open QOU.Core.C1GevreyLinearCoeffAlgebra

variable {q : ℝ} {k : ℕ} {b : ℕ → ℝ}

/-- **The C1 case** (`k = 2`): `B = (1 − log_q(q − q⁻¹))/2`. -/
theorem c1_linear_coeff (hq : 1 < q) (hb : ∀ m, 0 < b m) (hrec : IsC1Solution q 2 b) :
    Tendsto (fun m : ℕ => (-logb q (b m) - (m : ℝ) ^ 2 / 4) / m) atTop
      (𝓝 ((1 - logb q (q - q⁻¹)) / 2)) := by
  have := linear_coeff_tendsto hq (by norm_num) hb hrec
  have e : linCoeff q 2 = (1 - logb q (q - q⁻¹)) / 2 := by
    unfold linCoeff; norm_num
  rwa [e] at this

end C1GevreyLinearCoeff
