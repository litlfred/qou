import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ConvergesToTsumOfAbsLeInvSq
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent.DeltaB3Summable
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.ModeSlotBose

/-!
# `FormCTwoLoopIndependence`: `modeSlot_convergesTo`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`. The slot of a line whose
weights are at most `1` in absolute value (one Bose mode, one Fermi mode) is a located cut, by the
inverse-square rate. No `[Coev E]` is used.

Archimedean step: T2 modeSlot_convergesTo
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Core.CutLimit QOU.Transcendental.InvSquareSeriesLocatedCut
open QOU.Archimedean.AlphaEmFormCConditionalContent

/-- **The slot is a located cut** for `q ≥ 1` and weights `|c n| ≤ 1`, by the rate `2/(n+1)`. -/
theorem modeSlot_convergesTo {q : ℝ} (hq : 1 ≤ q) {c : ℕ → ℤ} (hc : ∀ n, |(c n : ℝ)| ≤ 1) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n,
        (c (k + 1) : ℝ) * ((1 - (q ^ 2)⁻¹ ^ (k + 1)) / ((k + 1 : ℕ) : ℝ) ^ 3))
      (modeSlot c q) := by
  refine convergesTo_tsum_of_abs_le_inv_sq fun k => ?_
  have hnn := deltaB3_term_nonneg hq k
  rw [abs_mul, abs_of_nonneg hnn]
  refine (mul_le_of_le_one_left hnn (hc _)).trans ?_
  have hk1 : (1 : ℝ) ≤ (k : ℝ) + 1 := by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
  have h0 : 0 ≤ (q ^ 2)⁻¹ ^ (k + 1) := by positivity
  push_cast
  calc (1 - (q ^ 2)⁻¹ ^ (k + 1)) / ((k : ℝ) + 1) ^ 3
      ≤ 1 / ((k : ℝ) + 1) ^ 3 := by gcongr; linarith
    _ ≤ 1 / ((k : ℝ) + 1) ^ 2 :=
        one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ hk1 (by norm_num))

end QOU.Archimedean.FormCTwoLoopIndependence
