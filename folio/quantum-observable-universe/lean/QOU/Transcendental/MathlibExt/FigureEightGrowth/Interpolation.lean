import QOU.Transcendental.MathlibExt.FigureEightGrowth.Interpolation.InterpNat

/-!
# An interpolation of the partial products

`interp u h` takes the value `∏_{j ≤ k} (2 cosh u - 2 cosh (jh))` at `kh`.

Source: H. Murakami, *The colored Jones polynomial, the Chern–Simons invariant, and the Reidemeister
torsion of the figure-eight knot* [murakami-h2011]. The proof here is not the one of the source,
which uses an integral of the quantum dilogarithm.

Archimedean step: T3 interp_half_eq
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

/-- the exponent for `0 ≤ Re w ≤ u` -/
noncomputable def expoF (u : ℝ) (w : ℂ) : ℂ :=
  u * w + cLiTwo (exp (-w - u)) - cLiTwo (exp (w - u))

theorem interp_half_eq {u : ℝ} (hu : 0 < u) : ∃ C : ℝ, 0 < C ∧ ∀ N : ℕ, 0 < N → ∀ w : ℂ,
    0 ≤ w.re → w.re ≤ u → ∃ r : ℂ, ‖r‖ ≤ C ∧
      (w.re = 0 → ‖r‖ ≤ C / N) ∧
      interp u (xiOf u / N) (w - xiOf u / N / 2) =
        exp (expoF u w / (xiOf u / N) + r) * (exp (-(u / 2)) / (1 - exp (-u))) := by
  have hξ : 0 < (xiOf u).re := by simpa using hu
  obtain ⟨C, hC, h⟩ := qPochInf_half_asymp hξ
  have hq : 0 < 1 - Real.exp (-u) := sub_pos.2 (Real.exp_lt_one_iff.2 (neg_lt_zero.2 hu))
  refine ⟨2 * C + 2 * C / (1 - Real.exp (-u)), by positivity, fun N hN w hw0 hw1 => ?_⟩
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hn1 : ‖exp (w - u)‖ ≤ 1 := by rw [norm_exp, Real.exp_le_one_iff]; simp; linarith
  have hn2 : ‖exp (-w - u)‖ = Real.exp (-w.re - u) := by rw [norm_exp]; simp
  have hn3 : ‖exp (-w - u)‖ ≤ 1 := by rw [hn2, Real.exp_le_one_iff]; linarith
  obtain ⟨r1, e1, b1, c1⟩ := h N hN _ hn1
  obtain ⟨r2, e2, b2, c2⟩ := h N hN _ hn3
  have h0 : xiOf u / N ≠ 0 := by
    refine div_ne_zero (fun h => ?_) (by exact_mod_cast hN.ne')
    rw [h] at hξ; simp at hξ
  refine ⟨r2 - r1, ?_, fun hw => ?_, ?_⟩
  · refine (norm_sub_le _ _).trans ?_
    have : 0 ≤ 2 * C / (1 - Real.exp (-u)) := by positivity
    linarith
  · have k1 : ‖exp (w - u)‖ = Real.exp (-u) := by rw [norm_exp]; simp [hw]
    have k2 : ‖exp (-w - u)‖ = Real.exp (-u) := by rw [hn2, hw]; simp
    have := c1 (by rw [k1]; linarith)
    have := c2 (by rw [k2]; linarith)
    rw [k1] at *; rw [k2] at *
    refine (norm_sub_le _ _).trans ?_
    have e : (2 * C + 2 * C / (1 - Real.exp (-u))) / N =
      2 * C / N + (C / N / (1 - Real.exp (-u)) + C / N / (1 - Real.exp (-u))) := by field_simp; ring
    rw [e]
    have : 0 ≤ 2 * C / N := by positivity
    linarith
  · set hh := xiOf u / N with hhd
    have a1 : exp (w - hh / 2 - u) = exp (w - u) * exp (-(hh / 2)) := by
      rw [← Complex.exp_add]; congr 1; ring
    have a2 : exp (-(w - hh / 2) - u - hh) = exp (-w - u) * exp (-(hh / 2)) := by
      rw [← Complex.exp_add]; congr 1; ring
    have a3 : exp (u * (w - hh / 2) / hh) = exp (u * w / hh) * exp (-(u / 2)) := by
      rw [← Complex.exp_add]; congr 1; field_simp; ring
    unfold interp
    rw [a1, a2, a3, e1, e2]
    have a4 : exp (expoF u w / hh + (r2 - r1)) = exp (u * w / hh) *
        exp (-(cLiTwo (exp (w - u)) / hh) - r1) * (exp (-(cLiTwo (exp (-w - u)) / hh) - r2))⁻¹ := by
      rw [← Complex.exp_neg, ← Complex.exp_add, ← Complex.exp_add]; congr 1
      unfold expoF; ring
    rw [a4]
    have := exp_ne_zero (-(cLiTwo (exp (-w - u)) / hh) - r2)
    have := one_sub_exp_ne hu
    field_simp

end MathlibExt.FigureEightGrowth
