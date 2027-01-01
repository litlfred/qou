import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Interpolation.ColoredJones41EqSum

/-!
# Interpolation of the partial products: `interpC_half_eq`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `interpC_half_eq`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

/-- The exponent of the interpolation. -/
noncomputable def expoC (u w : ℂ) : ℂ := u * w + cLiTwo (exp (-w - u)) - cLiTwo (exp (w - u))

/-- **Asymptotics of the interpolation**, uniformly for `|Re w| ≤ Re u`; the remainder is
`O(1/N)` where `|Re w| ≤ ρ < Re u`. -/
theorem interpC_half_eq {u : ℂ} (hu : 0 < u.re) {ρ : ℝ} (hρ : ρ < u.re) :
    ∃ C : ℝ, 0 < C ∧ ∀ N : ℕ, 0 < N → ∀ w : ℂ,
    -u.re ≤ w.re → w.re ≤ u.re → ∃ r : ℂ, ‖r‖ ≤ C ∧ (|w.re| ≤ ρ → ‖r‖ ≤ C / N) ∧
      interpC u (xiC u / N) (w - xiC u / N / 2) =
        exp (expoC u w / (xiC u / N) + r) * (exp (-(u / 2)) / (1 - exp (-u))) := by
  have hξ : 0 < (xiC u).re := by rw [xiC_re]; exact hu
  obtain ⟨C, hC, h⟩ := qPochInf_half_asymp hξ
  have hq : 0 < 1 - Real.exp (ρ - u.re) := sub_pos.2 (Real.exp_lt_one_iff.2 (by linarith))
  refine ⟨2 * C + 2 * C / (1 - Real.exp (ρ - u.re)), by positivity, fun N hN w hw0 hw1 => ?_⟩
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hn1 : ‖exp (w - u)‖ ≤ 1 := by rw [norm_exp, Real.exp_le_one_iff]; simp; linarith
  have hn2 : ‖exp (-w - u)‖ = Real.exp (-w.re - u.re) := by rw [norm_exp]; simp
  have hn3 : ‖exp (-w - u)‖ ≤ 1 := by rw [hn2, Real.exp_le_one_iff]; linarith
  obtain ⟨r1, e1, b1, c1⟩ := h N hN _ hn1
  obtain ⟨r2, e2, b2, c2⟩ := h N hN _ hn3
  have h0 : xiC u / N ≠ 0 := by
    refine div_ne_zero (fun h => ?_) (by exact_mod_cast hN.ne')
    rw [h] at hξ; simp at hξ
  refine ⟨r2 - r1, ?_, fun hw => ?_, ?_⟩
  · refine (norm_sub_le _ _).trans ?_
    have : 0 ≤ 2 * C / (1 - Real.exp (ρ - u.re)) := by positivity
    linarith
  · obtain ⟨w1, w2⟩ := abs_le.1 hw
    have k1 : ‖exp (w - u)‖ ≤ Real.exp (ρ - u.re) := by
      rw [norm_exp, Real.exp_le_exp, Complex.sub_re]; linarith
    have k2 : ‖exp (-w - u)‖ ≤ Real.exp (ρ - u.re) := by
      rw [hn2, Real.exp_le_exp]; linarith
    have d1 := c1 (by linarith)
    have d2 := c2 (by linarith)
    have hCN : 0 ≤ C / N := by positivity
    have f1 : C / N / (1 - ‖exp (w - u)‖) ≤ C / N / (1 - Real.exp (ρ - u.re)) :=
      div_le_div_of_nonneg_left hCN hq (by linarith)
    have f2 : C / N / (1 - ‖exp (-w - u)‖) ≤ C / N / (1 - Real.exp (ρ - u.re)) :=
      div_le_div_of_nonneg_left hCN hq (by linarith)
    refine (norm_sub_le _ _).trans ?_
    have e : (2 * C + 2 * C / (1 - Real.exp (ρ - u.re))) / N =
      2 * C / N + (C / N / (1 - Real.exp (ρ - u.re)) + C / N / (1 - Real.exp (ρ - u.re))) := by
        field_simp; ring
    rw [e]
    have : 0 ≤ 2 * C / N := by positivity
    linarith
  · set hh := xiC u / N with hhd
    have a1 : exp (w - hh / 2 - u) = exp (w - u) * exp (-(hh / 2)) := by
      rw [← Complex.exp_add]; congr 1; ring
    have a2 : exp (-(w - hh / 2) - u - hh) = exp (-w - u) * exp (-(hh / 2)) := by
      rw [← Complex.exp_add]; congr 1; ring
    have a3 : exp (u * (w - hh / 2) / hh) = exp (u * w / hh) * exp (-(u / 2)) := by
      rw [← Complex.exp_add]; congr 1; field_simp; ring
    unfold interpC
    rw [a1, a2, a3, e1, e2]
    have a4 : exp (expoC u w / hh + (r2 - r1)) = exp (u * w / hh) *
        exp (-(cLiTwo (exp (w - u)) / hh) - r1) * (exp (-(cLiTwo (exp (-w - u)) / hh) - r2))⁻¹ := by
      rw [← Complex.exp_neg, ← Complex.exp_add, ← Complex.exp_add]; congr 1
      unfold expoC; ring
    rw [a4]
    have := exp_ne_zero (-(cLiTwo (exp (-w - u)) / hh) - r2)
    have := one_sub_exp_neg_ne hu
    field_simp

end MathlibExt.MurakamiYokota
