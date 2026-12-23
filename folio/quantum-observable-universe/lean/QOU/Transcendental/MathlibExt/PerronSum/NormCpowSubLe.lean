import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# The increment of a complex power

Step of `QOU.Transcendental.MathlibExt.PerronSum`; bean qou-pddf.

Archimedean step: T2 norm_cpow_sub_le
-/

set_option autoImplicit false

namespace PerronSum

open Complex

/-- The increment of a power over a unit step, in two ways. -/
theorem norm_cpow_sub_le {x : ℝ} (hx : 0 < x) {s : ℂ} (hs : 0 ≤ s.re) :
    ‖((x : ℂ) + 1) ^ (s + 1) - (x : ℂ) ^ (s + 1)‖ ≤ ‖s + 1‖ * (x + 1) ^ s.re ∧
    ‖((x : ℂ) + 1) ^ (s + 1) - (x : ℂ) ^ (s + 1)‖ ≤ 2 * (x + 1) ^ (s.re + 1) := by
  have hs1 : s + 1 ≠ 0 := fun h => by have := congrArg re h; simp at this; linarith
  have e : (x : ℂ) + 1 = ((x + 1 : ℝ) : ℂ) := by push_cast; rfl
  constructor
  · have := (convex_Icc x (x + 1)).norm_image_sub_le_of_norm_hasDerivWithin_le
      (f := fun t : ℝ => (t : ℂ) ^ (s + 1)) (f' := fun t : ℝ => (s + 1) * (t : ℂ) ^ s)
      (C := ‖s + 1‖ * (x + 1) ^ s.re) (x := x) (y := x + 1) (fun t ht => ?_) (fun t ht => ?_)
      ⟨le_rfl, by linarith⟩ ⟨by linarith, le_rfl⟩
    · rw [e]; simpa using this
    · have h := hasDerivAt_ofReal_cpow_const (x := t) (hx.trans_le ht.1).ne' hs1
      simpa using h.hasDerivWithinAt
    · rw [norm_mul, norm_cpow_eq_rpow_re_of_pos (hx.trans_le ht.1)]
      gcongr
      · exact (hx.trans_le ht.1).le
      · exact ht.2
  · refine (norm_sub_le _ _).trans ?_
    rw [e, norm_cpow_eq_rpow_re_of_pos (by linarith), norm_cpow_eq_rpow_re_of_pos hx, two_mul]
    simp only [add_re, one_re]
    gcongr
    linarith

end PerronSum
