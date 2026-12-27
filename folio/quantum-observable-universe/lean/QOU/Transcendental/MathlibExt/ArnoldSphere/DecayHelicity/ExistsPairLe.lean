import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.NormCutLe
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 15 of 17: `exists_pair_le`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_pair_le
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

section Cut
variable {A : E3 → E3} {C c : ℝ}
variable (hA : ContDiff ℝ 2 A) (hC : 0 ≤ C) (bA : ∀ x, ‖A x‖ ≤ C * h1 x)
  (bJ : ∀ x, ‖curl A x‖ ≤ C * h1 x ^ 2)
include hA hC bA bJ

lemma exists_pair_le : ∃ K, 0 ≤ K ∧ ∀ r, 0 < r → r ≤ 1 → ∀ p : E3 × E3,
    ‖gauss p.1 p.2 (curl (cut A r) p.1) (curl (cut A r) p.2)‖ ≤ K * majorant p := by
  obtain ⟨K, hK, h⟩ := exists_norm_curl_cut_le hA hC bA bJ
  refine ⟨6 * (15 * K ^ 2), by positivity, fun r hr hr1 p => ?_⟩
  have p1 := h1_pos p.1
  have p2 := h1_pos p.2
  have hk := ker_nonneg (p.1 - p.2)
  have key : ‖curl (cut A r) p.1‖ * ‖curl (cut A r) p.2‖ ≤
      15 * K ^ 2 * (h1 p.1 * h1 p.2 ^ 2 + h1 p.1 ^ 2 * h1 p.2) := by
    by_cases hx : 2 < ‖r • p.2‖
    · rw [curl_cut_eq_zero hA hx, norm_zero, mul_zero]; positivity
    · rw [not_lt, norm_smul, Real.norm_eq_abs, abs_of_pos hr] at hx
      have a1 : r ^ 2 * h1 p.2 ≤ 13 * h1 p.2 ^ 2 := by
        have b1 : h1 p.2 * (1 + nrm p.2 ^ 2) = 1 := inv_mul_cancel₀ (by positivity)
        have b2 := nrm_sq_le p.2
        have b3 : r ^ 2 * (1 + nrm p.2 ^ 2) ≤ 13 := by
          have b4 : (r * ‖p.2‖) ^ 2 ≤ 2 ^ 2 := pow_le_pow_left₀ (by positivity) hx 2
          have b5 : r ^ 2 ≤ 1 := pow_le_one₀ hr.le hr1
          have b6 := mul_le_mul_of_nonneg_left b2 (sq_nonneg r)
          nlinarith
        calc r ^ 2 * h1 p.2 = r ^ 2 * h1 p.2 * (h1 p.2 * (1 + nrm p.2 ^ 2)) := by rw [b1, mul_one]
          _ = r ^ 2 * (1 + nrm p.2 ^ 2) * h1 p.2 ^ 2 := by ring
          _ ≤ _ := mul_le_mul_of_nonneg_right b3 (by positivity)
      have c1 := h1_le_one p.1
      have c2 := h1_le_one p.2
      have hsq1 : h1 p.1 ^ 2 ≤ h1 p.1 := by nlinarith
      calc ‖curl (cut A r) p.1‖ * ‖curl (cut A r) p.2‖
          ≤ (K * (h1 p.1 ^ 2 + r * h1 p.1)) * (K * (h1 p.2 ^ 2 + r * h1 p.2)) :=
            mul_le_mul (h r hr _) (h r hr _) (norm_nonneg _) (by positivity)
        _ = K ^ 2 * (h1 p.1 ^ 2 * h1 p.2 ^ 2 + r * (h1 p.1 ^ 2 * h1 p.2) +
              r * (h1 p.1 * h1 p.2 ^ 2) + h1 p.1 * (r ^ 2 * h1 p.2)) := by ring
        _ ≤ K ^ 2 * (h1 p.1 * h1 p.2 ^ 2 + 1 * (h1 p.1 ^ 2 * h1 p.2) +
              1 * (h1 p.1 * h1 p.2 ^ 2) + h1 p.1 * (13 * h1 p.2 ^ 2)) := by gcongr
        _ ≤ _ := by
          have : 0 ≤ K ^ 2 * (h1 p.1 ^ 2 * h1 p.2) := by positivity
          nlinarith
  rw [Real.norm_eq_abs]
  refine (abs_gauss_le _ _ _ _).trans ?_
  rw [majorant]
  have := mul_le_mul_of_nonneg_left key hk
  linarith

end Cut

end MathlibExt.ArnoldSphere
