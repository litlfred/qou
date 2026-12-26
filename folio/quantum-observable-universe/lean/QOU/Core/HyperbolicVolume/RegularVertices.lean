import QOU.Core.HyperbolicVolume.Coordinates
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# The vertices of a regular ideal tetrahedron

Let `w² = w - 1`, so `w` is a primitive sixth root of unity. The points `0, 1, -w, w - 1` of `ℂ` are the
vertices of a regular ideal tetrahedron. Complex conjugation exchanges the last two and fixes the first
two (`conj_regV`). As null vectors `(|z|², z, 1)` they are linearly independent (`det4_regE_ne_zero`), and
one of the two roots `w`, `w̄` makes them positively oriented (`exists_det4_regE_pos`).
-/

noncomputable section

namespace QOU.HyperbolicVolume

open Complex

/-- The vertices of a regular ideal tetrahedron, for `w² = w - 1`. -/
def regV (w : ℂ) : Fin 4 → ℂ := ![0, 1, -w, w - 1]

/-- The same as null vectors. -/
def regE (w : ℂ) (i : Fin 4) : ℝ × ℂ × ℝ := (normSq (regV w i), regV w i, 1)

variable {w : ℂ} (hw : w ^ 2 = w - 1)
include hw

theorem im_ne_zero_of_sq_eq : w.im ≠ 0 := fun h => by
  have h1 := congrArg Complex.re hw
  simp only [sq, mul_re, sub_re, one_re, h] at h1
  nlinarith [sq_nonneg (w.re - 1 / 2)]

theorem conj_of_sq_eq : (starRingEnd ℂ) w = 1 - w := by
  have h1 := congrArg Complex.im hw
  simp only [sq, mul_im, sub_im, one_im] at h1
  have h2 : w.im * (2 * w.re - 1) = 0 := by linear_combination h1
  have h3 := (mul_eq_zero.1 h2).resolve_left (im_ne_zero_of_sq_eq hw)
  apply Complex.ext
  · rw [conj_re, sub_re, one_re]; linear_combination h3
  · rw [conj_im, sub_im, one_im, zero_sub]

theorem conj_regV (i : Fin 4) : (starRingEnd ℂ) (regV w i) = regV w (Equiv.swap 2 3 i) := by
  have h := conj_of_sq_eq hw
  fin_cases i
  · show (starRingEnd ℂ) 0 = (0 : ℂ); simp
  · show (starRingEnd ℂ) 1 = (1 : ℂ); simp
  · show (starRingEnd ℂ) (-w) = w - 1; rw [map_neg, h]; ring
  · show (starRingEnd ℂ) (w - 1) = -w; rw [map_sub, h, map_one]; ring

theorem normSq_of_sq_eq : normSq w = 1 := by
  apply Complex.ofReal_injective
  rw [← mul_conj, conj_of_sq_eq hw, ofReal_one]; linear_combination -hw

theorem normSq_sub_one_of_sq_eq : normSq (w - 1) = 1 := by
  rw [← hw, map_pow, normSq_of_sq_eq hw, one_pow]

/-- **The orientation of the regular ideal tetrahedron.** -/
theorem det4_regE : det4 (regE w) = 3 * w.im := by
  have h2 : normSq (-w) = 1 := by rw [normSq_neg, normSq_of_sq_eq hw]
  simp [det4, d4, regE, regV, h2, normSq_sub_one_of_sq_eq hw]
  ring

end QOU.HyperbolicVolume
