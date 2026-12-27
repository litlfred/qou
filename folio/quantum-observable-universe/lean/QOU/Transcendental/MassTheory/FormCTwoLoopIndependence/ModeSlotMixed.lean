import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent.DeltaB3Summable
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.ModeSlotBose

/-!
# `FormCTwoLoopIndependence`: `modeSlot_mixed`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`. The slot of `b` Bose modes and `f` Fermi modes.

Archimedean step: T3 modeSlot_mixed
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Archimedean.AlphaEmFormCConditionalContent

/-- **Slot of `b` Bose and `f` Fermi modes.** A Fermi mode has weights `(−1)ⁿ⁺¹`; its even windings
carry `Δ(q²)/8` each way, so it contributes `Δ(q) − Δ(q²)/4`. -/
theorem modeSlot_mixed {q : ℝ} (hq : 1 ≤ q) (b f : ℤ) :
    modeSlot (fun n => b + f * (-1) ^ (n + 1)) q =
      b * deltaB3 q + f * (deltaB3 q - deltaB3 (q ^ 2) / 4) := by
  set t : ℕ → ℝ := fun n => (1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3 with ht
  have hs : Summable t := deltaB3_summable hq
  have hq2 : 1 ≤ q ^ 2 := one_le_pow₀ hq
  have hodd : ∀ k : ℕ, t (2 * k + 1) =
      (1 - ((q ^ 2) ^ 2)⁻¹ ^ (k + 1)) / ((k + 1 : ℕ) : ℝ) ^ 3 / 8 := fun k => by
    have h2 : ((q ^ 2) ^ 2)⁻¹ ^ (k + 1) = (q ^ 2)⁻¹ ^ (2 * k + 1 + 1) := by
      rw [← inv_pow, ← pow_mul]; congr 1
    simp only [ht, h2]
    have : ((2 * k + 1 + 1 : ℕ) : ℝ) = 2 * ((k + 1 : ℕ) : ℝ) := by push_cast; ring
    rw [this, mul_pow, div_div]; congr 1; ring
  have he : Summable fun k => t (2 * k) := hs.comp_injective fun a b h => by simpa using h
  have ho : Summable fun k => t (2 * k + 1) := hs.comp_injective fun a b h => by simpa using h
  have hosum : ∑' k, t (2 * k + 1) = deltaB3 (q ^ 2) / 8 := by
    simp_rw [hodd]; rw [tsum_div_const]; rfl
  have hD : ∑' k, t (2 * k) + ∑' k, t (2 * k + 1) = deltaB3 q := tsum_even_add_odd he ho
  set g : ℕ → ℝ := fun n => (((b + f * (-1) ^ (n + 1 + 1) : ℤ)) : ℝ) * t n with hg
  have ge : ∀ k, g (2 * k) = (b + f : ℝ) * t (2 * k) := fun k => by
    have : ((-1 : ℝ)) ^ (2 * k + 1 + 1) = 1 := Even.neg_one_pow ⟨k + 1, by ring⟩
    simp only [hg]; push_cast; rw [this, mul_one]
  have go : ∀ k, g (2 * k + 1) = (b - f : ℝ) * t (2 * k + 1) := fun k => by
    have : ((-1 : ℝ)) ^ (2 * k + 1 + 1 + 1) = -1 := Odd.neg_one_pow ⟨k + 1, by ring⟩
    simp only [hg]; push_cast; rw [this]; ring
  have hG : ∑' k, g (2 * k) + ∑' k, g (2 * k + 1) = ∑' n, g n :=
    tsum_even_add_odd (by simp_rw [ge]; exact he.mul_left _) (by simp_rw [go]; exact ho.mul_left _)
  have hm : modeSlot (fun n => b + f * (-1) ^ (n + 1)) q = ∑' n, g n := rfl
  rw [hm, ← hG]
  simp_rw [ge, go]
  rw [tsum_mul_left, tsum_mul_left]
  linear_combination (b + f : ℝ) * hD - 2 * (f : ℝ) * hosum

end QOU.Archimedean.FormCTwoLoopIndependence
