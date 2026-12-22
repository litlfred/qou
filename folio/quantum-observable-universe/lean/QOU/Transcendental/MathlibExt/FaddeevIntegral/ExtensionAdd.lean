/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExistsStepsNeZero
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulEqOneOfMulEqInt
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionEqZeroOfPole
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueAdd

/-!
# Faddeev's integral: shift equations of the extension

Archimedean step: T3 `extension_add`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- **The shift equation by `b`**, wherever its factor does not vanish. -/
theorem extension_add (hb : 0 < b.re) (hf : 1 - expMul b w ≠ 0) :
    extension b (w + b) = (1 - expMul b w) * extension b w := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  by_cases hp : ∃ m n : ℕ, w * b = -(m + n * (b * b))
  · obtain ⟨m, n, h⟩ := hp
    rcases n with _ | n
    · exact absurd (by rw [expMul_eq_one_of_mul_eq_int (k := -(m:ℤ)) (by push_cast; rw [h]; simp), sub_self]) hf
    · rw [extension_eq_zero_of_pole hb h, extension_eq_zero_of_pole (m := m) (n := n) hb (by push_cast at h ⊢; linear_combination h), mul_zero]
  · push_neg at hp
    obtain ⟨m, hm, hne⟩ := exists_steps_ne_zero hb hp
    rcases m with _ | m
    · have h0 : 0 < w.re := by simpa using hm
      have h1 : 0 < (w + b).re := by rw [add_re]; linarith
      rw [extension_eq hb (m := 0) (by simpa using h1) (by simp), extension_eq hb (m := 0) hm (by simp)]
      simp only [shiftLeft, Finset.range_zero, Finset.prod_empty, div_one, Nat.cast_zero, zero_mul, add_zero]
      exact halfPlaneValue_add hb h0
    · have e : ∀ j : ℕ, w + b + j * b = w + ((j + 1 : ℕ) : ℂ) * b := fun j => by push_cast; ring
      rw [extension_eq hb (m := m) (by rw [e]; exact hm) (fun j hj => by rw [e]; exact hne _ (by omega)),
        extension_eq hb hm hne]
      unfold shiftLeft
      rw [Finset.prod_range_succ']
      simp only [e, Nat.cast_zero, zero_mul, add_zero]
      field_simp

end Complex.Faddeev
