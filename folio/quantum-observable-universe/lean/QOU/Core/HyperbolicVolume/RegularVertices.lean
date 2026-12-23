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

theorem det4_regE_ne_zero : det4 (regE w) ≠ 0 := by
  have hli : LinearIndependent ℝ (regE w) := by
    refine Fintype.linearIndependent_iff.2 fun c hc => ?_
    rw [Fin.sum_univ_four] at hc
    have e0 : regE w 0 = (0, 0, 1) := by simp [regE, regV]
    have e1 : regE w 1 = (1, 1, 1) := by simp [regE, regV]
    have e2 : regE w 2 = (1, -w, 1) := by simp [regE, regV, normSq_of_sq_eq hw]
    have e3 : regE w 3 = (1, w - 1, 1) := by simp [regE, regV, normSq_sub_one_of_sq_eq hw]
    rw [e0, e1, e2, e3] at hc
    have h0 := congrArg (fun X : ℝ × ℂ × ℝ => X.1) hc
    have h1 := congrArg (fun X : ℝ × ℂ × ℝ => X.2.1.re) hc
    have h2 := congrArg (fun X : ℝ × ℂ × ℝ => X.2.1.im) hc
    have h3 := congrArg (fun X : ℝ × ℂ × ℝ => X.2.2) hc
    simp at h0 h1 h2 h3
    have h4 : (c 3 - c 2) * w.im = 0 := by linear_combination h2
    have h5 := (mul_eq_zero.1 h4).resolve_right (im_ne_zero_of_sq_eq hw)
    have h6 : c 3 = c 2 := sub_eq_zero.1 h5
    rw [h6] at h0 h1 h3
    have h7 : c 1 = c 2 := by linear_combination h1
    have h8 : c 2 = 0 := by linarith
    intro i
    fin_cases i
    · show c 0 = 0; linarith
    · exact h7.trans h8
    · exact h8
    · exact h6.trans h8
  exact (isUnit_det4_iff.2 ⟨hli, hli.span_eq_top_of_card_eq_finrank (by simp [finrank_V])⟩).ne_zero

omit hw in
theorem regV_one_sub (i : Fin 4) : regV (1 - w) i = regV w (Equiv.swap 2 3 i) := by
  fin_cases i
  · rfl
  · rfl
  · show -(1 - w) = w - 1; ring
  · show 1 - w - 1 = -w; ring

/-- One of the two sixth roots of unity gives a positively oriented tetrahedron. -/
theorem exists_det4_regE_pos : ∃ w : ℂ, w ^ 2 = w - 1 ∧ 0 < det4 (regE w) := by
  rcases lt_or_gt_of_ne (det4_regE_ne_zero hw) with h | h
  · refine ⟨1 - w, by linear_combination hw, ?_⟩
    have e : regE (1 - w) = regE w ∘ Equiv.swap 2 3 := funext fun i => by
      simp only [regE, Function.comp_apply, regV_one_sub]
    rw [e, det4.map_perm, Equiv.Perm.sign_swap (by decide)]
    simpa using h
  · exact ⟨w, hw, h⟩

end QOU.HyperbolicVolume
