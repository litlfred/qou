import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.DeltaB3SqLt
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.ModeSlotMixed
import QOU.Transcendental.StandardModel.AlphaEmFormCDefectPositivity

/-!
# `FormCTwoLoopIndependence`: `mode_content_unique`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`. The value of the slot at a single `q` fixes the mode content.

Archimedean step: T3 mode_content_unique
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Archimedean.AlphaEmFormCConditionalContent

open QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive (deltaB3_pos)

/-- **The mode content is forced.** At any one `q > 1`, `b` Bose and `f` Fermi modes give the value
of the conjecture only for `b = 1`, `f = 0`. -/
theorem mode_content_unique {q : ℝ} (hq : 1 < q) (b f : ℕ) :
    modeSlot (fun n => (b : ℤ) + (f : ℤ) * (-1) ^ (n + 1)) q = deltaB3 q ↔ b = 1 ∧ f = 0 := by
  rw [modeSlot_mixed hq.le]
  constructor
  · intro h
    push_cast at h
    have hp := deltaB3_pos hq
    have hp2 := deltaB3_pos (one_lt_pow₀ hq (two_ne_zero))
    have hlt := deltaB3_sq_lt hq
    have key : ((b : ℝ) + f - 1) * deltaB3 q = f * deltaB3 (q ^ 2) / 4 := by linear_combination h
    rcases Nat.eq_zero_or_pos f with rfl | hf
    · refine ⟨?_, rfl⟩
      have : ((b : ℝ) - 1) * deltaB3 q = 0 := by simpa using key
      have := (mul_eq_zero.1 this).resolve_right hp.ne'
      exact_mod_cast sub_eq_zero.1 this
    · exfalso
      have hf' : (1 : ℝ) ≤ f := by exact_mod_cast hf
      have hup : ((b : ℝ) + f - 1) * deltaB3 q < f / 2 * deltaB3 q := by
        rw [key]; nlinarith
      have h1 : (b : ℝ) + f - 1 < f / 2 := lt_of_mul_lt_mul_right hup hp.le
      have h0 : 0 < (b : ℝ) + f - 1 := by
        have : 0 < ((b : ℝ) + f - 1) * deltaB3 q := by rw [key]; positivity
        exact pos_of_mul_pos_left this hp.le
      have h2 : (1 : ℕ) < b + f := by exact_mod_cast (by linarith : (1 : ℝ) < b + f)
      have h3 : 2 * b + f < 2 := by exact_mod_cast (by linarith : 2 * (b : ℝ) + f < 2)
      omega
  · rintro ⟨rfl, rfl⟩; simp

end QOU.Archimedean.FormCTwoLoopIndependence
