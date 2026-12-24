import QOU.Transcendental.MassTheory.FormCMellinOrder.ThermalWinding

/-!
# `FormCMellinOrder`, step 11 of 14: `thermalWinding_power`

Split from `QOU.Transcendental.MassTheory.FormCMellinOrder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCMellinOrder.lean`.

Archimedean step: T3 thermalWinding_power
-/

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-- **Polylog order = total dimension `D`.** At winding `n ≥ 1` on a circle of length `β > 0`
(`a = (nβ)²`), the term is `Γ(D/2) / ((πβ²)^{D/2} n^D)`. -/
theorem thermalWinding_power {D β n : ℝ} (hD : 0 < D) (hβ : 0 < β) (hn : 0 < n) :
    ∫ s in Ioi (0 : ℝ), (4 * π * s) ^ (-(D / 2)) * exp (-((n * β) ^ 2 / (4 * s))) / s =
      Real.Gamma (D / 2) / ((π * β ^ 2) ^ (D / 2) * n ^ D) := by
  rw [thermalWinding hD (by positivity)]
  congr 1
  rw [show π * (n * β) ^ 2 = (π * β ^ 2) * n ^ (2 : ℝ) by
      rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, rpow_natCast]; ring,
    Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_mul hn.le]
  congr 2
  ring

/-! ## §5 (c) The Bose index on the whole Schwinger form: `n^{−dL/2}` -/

end FormCMellinOrder
end QOU.Archimedean
