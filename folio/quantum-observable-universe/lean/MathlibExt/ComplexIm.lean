import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

/-!
# Two facts on imaginary parts
-/

set_option autoImplicit false

namespace MathlibExt.ComplexIm

open Complex

/-- A number that makes two given products not real. -/
theorem exists_im_ne_zero {α β : ℂ} (ha : α ≠ 0) (hb : β ≠ 0) : ∃ t : ℂ, t ≠ 0 ∧ (t * α).im ≠ 0 ∧ (t * β).im ≠ 0 := by
  have h : ∀ {γ : ℂ}, γ ≠ 0 → γ.im ≠ 0 ∨ γ.re ≠ 0 := fun hγ => by
    by_contra hc
    push_neg at hc
    exact hγ (Complex.ext hc.2 hc.1)
  by_cases a : α.im = 0
  · have a' := (h ha).resolve_left (not_not.2 a)
    by_cases b : β.re = 0
    · have b' := (h hb).resolve_right (not_not.2 b)
      exact ⟨1 + I, fun e => by simpa using congrArg Complex.re e, by simpa [a] using a', by simpa [b] using b'⟩
    · exact ⟨I, I_ne_zero, by simpa [a] using a', by simpa using b⟩
  · by_cases b : β.im = 0
    · have b' := (h hb).resolve_left (not_not.2 b)
      by_cases a2 : α.re = 0
      · exact ⟨1 + I, fun e => by simpa using congrArg Complex.re e, by simpa [a2] using a, by simpa [b] using b'⟩
      · exact ⟨I, I_ne_zero, by simpa using a2, by simpa [b] using b'⟩
    · exact ⟨1, one_ne_zero, by simpa using a, by simpa using b⟩

/-- Twice the signed area of a triangle is positive when the ratio of two sides is in the upper half plane. -/
theorem area_pos {a b c Z : ℂ} (hZ : 0 < Z.im) (hab : b ≠ a) (h : c - a = Z * (b - a)) :
    0 < (starRingEnd ℂ a * b).im + (starRingEnd ℂ b * c).im + (starRingEnd ℂ c * a).im := by
  have hc : c = a + Z * (b - a) := by rw [← h]; ring
  have : (starRingEnd ℂ a * b).im + (starRingEnd ℂ b * c).im + (starRingEnd ℂ c * a).im = normSq (b - a) * Z.im := by
    rw [hc]
    simp only [mul_im, conj_re, conj_im, add_re, add_im, sub_re, sub_im, mul_re, normSq_apply]
    ring
  rw [this]
  exact mul_pos (normSq_pos.2 (sub_ne_zero.2 hab)) hZ

end MathlibExt.ComplexIm
