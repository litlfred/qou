import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent
import QOU.Transcendental.Realisation.BoseFromQSymmetric
import QOU.Transcendental.StandardModel.AlphaEmFormCDefectPositivity
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.ModeSlotQplane

/-!
# `FormCTwoLoopIndependence`: `modeSlot_fermi_lt`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 modeSlot_fermi_lt
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Archimedean.AlphaEmFormCConditionalContent
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Transcendental.BoseFromQSymmetric
open QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive (deltaB3_pos)

/-- **One Fermi mode gives less than the defect.** -/
theorem modeSlot_fermi_lt {q : ℝ} (hq : 1 < q) :
    modeSlot (fun n => (-1) ^ (n + 1)) q < deltaB3 q := by
  have hs := deltaB3_summable hq.le
  have hnn := deltaB3_term_nonneg hq.le
  have habs : ∀ n : ℕ, |(((-1 : ℤ) ^ (n + 1 + 1) : ℤ) : ℝ)| = 1 := fun n => by
    push_cast; rw [abs_pow, abs_neg, abs_one, one_pow]
  have hle : ∀ n : ℕ, (((-1 : ℤ) ^ (n + 1 + 1) : ℤ) : ℝ) *
      ((1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3) ≤
      (1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3 := fun n =>
    mul_le_of_le_one_left (hnn n) ((le_abs_self _).trans (habs n).le)
  have hsf : Summable fun n : ℕ => (((-1 : ℤ) ^ (n + 1 + 1) : ℤ) : ℝ) *
      ((1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3) := by
    refine Summable.of_norm_bounded hs (fun n => ?_)
    rw [Real.norm_eq_abs, abs_mul, habs, one_mul, abs_of_nonneg (hnn n)]
  refine hsf.tsum_lt_tsum (i := 1) hle ?_ hs
  have hu : (q ^ 2)⁻¹ ^ (1 + 1) < 1 := by
    apply pow_lt_one₀ (by positivity) _ (by norm_num)
    exact inv_lt_one_of_one_lt₀ (one_lt_pow₀ hq (by norm_num))
  have hp : 0 < (1 - (q ^ 2)⁻¹ ^ (1 + 1)) / ((1 + 1 : ℕ) : ℝ) ^ 3 :=
    div_pos (by linarith) (by positivity)
  norm_num at hp ⊢
  linarith

end QOU.Archimedean.FormCTwoLoopIndependence
