import QOU.Transcendental.MathlibExt.CyclicPoch.ConstNorm
import QOU.Transcendental.MathlibExt.CyclicPoch.InterpConj
import QOU.Transcendental.MassTheory.FiveTwoVolume.Contour
import QOU.Transcendental.MassTheory.FiveTwoVolume.EdgeBound
import QOU.Transcendental.MassTheory.FiveTwoVolume.HalfPlaneCont
import QOU.Transcendental.MassTheory.FiveTwoVolume.Unfold
import QOU.Transcendental.MassTheory.FiveTwoVolume.UpperStep

/-!
# The single sum as two long integrals and a small remainder

Archimedean step: T3 contour_formula
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex _root_.MathlibExt.CyclicPoch ComplexConjugate MathlibExt.FigureEightGrowth

/-- `poly 0 = c̄³ ∫ lower/(w - 1) - c³ ∫ upper/(w - 1) + R` over horizontal segments of length `N` at the heights `-b` and `a`, with `|c|² = N` and
`|R| ≤ 3 N² (a + b) e^{πa}`. -/
theorem contour_formula {N : ℕ} (hN : N ≠ 0) : ∃ c : ℂ, ‖c‖ ^ 2 = N ∧ ∀ a b : ℝ, 0 < a → 0 < b → ∃ R : ℂ,
    ‖R‖ ≤ 3 * N ^ 2 * (a + b) * Real.exp (Real.pi * a) ∧
    poly N 0 = conj c ^ 3 * (∫ x : ℝ in (-(1 / 2))..(N - 1 / 2), lower N (x + ((-b : ℝ) : ℂ) * I) / (cexp (2 * Real.pi * I * (x + ((-b : ℝ) : ℂ) * I)) - 1)) -
      c ^ 3 * (∫ x : ℝ in (-(1 / 2))..(N - 1 / 2), upper N (x + (a : ℂ) * I) / (cexp (2 * Real.pi * I * (x + (a : ℂ) * I)) - 1)) + R := by
  obtain ⟨c, _, hc⟩ := interp_eq_upper hN
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hN
  obtain ⟨cu, cl, c1, c2⟩ := continuous_sides hN
  refine ⟨c, norm_const_sq hN hc, fun a b ha hb => ⟨I * ∫ y in (-b)..a, (integrand N (1 / 2 + y * I) - integrand N (-(1 / 2) + y * I)), ?_, ?_⟩⟩
  · rw [norm_mul, norm_I, one_mul]
    have key : ∀ y ∈ Set.uIoc (-b) a, ‖integrand N (1 / 2 + y * I) - integrand N (-(1 / 2) + y * I)‖ ≤ 3 * N ^ 2 * Real.exp (Real.pi * a) := by
      intro y hy
      rw [Set.uIoc_of_le (by linarith)] at hy
      refine abs_le_of_sq_le_sq' ?_ (by positivity) |>.2
      refine (norm_integrand_shift_le hN y).trans ?_
      have e1 : Real.exp (2 * Real.pi * y) ≤ Real.exp (Real.pi * a) ^ 2 := by
        rw [← Real.exp_nat_mul]; refine Real.exp_le_exp.2 ?_
        push_cast; nlinarith [Real.pi_pos, hy.2]
      have e2 : 1 ≤ Real.exp (Real.pi * a) ^ 2 := one_le_pow₀ (Real.one_le_exp (by have := Real.pi_pos; positivity))
      have e3 : (N : ℝ) ^ 3 ≤ N ^ 4 := pow_le_pow_right₀ hNr (by norm_num)
      calc 4 * (N : ℝ) ^ 3 * (1 + Real.exp (2 * Real.pi * y)) ≤ 4 * N ^ 4 * (2 * Real.exp (Real.pi * a) ^ 2) := by gcongr; linarith
        _ ≤ _ := by nlinarith [mul_pos (pow_pos (by linarith : (0 : ℝ) < N) 4) (pow_pos (Real.exp_pos (Real.pi * a)) 2)]
    refine (intervalIntegral.norm_integral_le_of_norm_le_const key).trans (le_of_eq ?_)
    rw [abs_of_pos (by linarith)]; ring
  · have h := poly_zero_eq_rectInt hN ha hb
    have t1 := integral_integrand_eq (N := N) ha.ne' (k := c ^ 3) (cu a ha) (fun x h1 h2 => by
      rw [edge, hc _ (by simp; linarith) (by simp; linarith) (by simpa using ha), upper, show (3 : ℂ) * upperLog N (x + a * I) =
        (3 : ℕ) * upperLog N (x + a * I) by norm_num, exp_nat_mul]; ring) fun z hz => (upper_lower_step hN z).1 (by rw [hz]; exact ha)
    have t2 := integral_integrand_eq (N := N) (h := -b) (by linarith) (k := conj c ^ 3) (cl (-b) (by linarith)) (fun x h1 h2 => by
      rw [edge, interp_conj hN (by simp; linarith) (by simp; linarith), hc _ (by simp; linarith) (by simp; linarith) (by simpa using hb), lower,
        map_mul]; ring) fun z hz => (upper_lower_step hN z).2 (by rw [hz]; linarith)
    rw [← h, rectInt, ← t1, ← t2, intervalIntegral.integral_sub (c1.intervalIntegrable _ _) (c2.intervalIntegrable _ _)]
    push_cast; ring

end QOU.Mass.FiveTwoVolume
