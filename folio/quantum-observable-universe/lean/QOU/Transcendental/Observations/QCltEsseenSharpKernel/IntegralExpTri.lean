import QOU.Transcendental.Observations.QCltEsseenSharpKernel.IntegralHalfZero

/-!
# `QCltEsseenSharpKernel`, step 4 of 13: `integral_exp_tri`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpKernel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_exp_tri
-/

namespace QOU.Observations.QCltEsseenSharpKernel

open MeasureTheory Real Complex Set
open scoped FourierTransform
variable {T : ℝ}

theorem integral_exp_tri (hT : 0 < T) (y : ℝ) :
    ∫ t : ℝ, cexp (t * y * I) * (tri T t : ℂ) = ((2 * π * kern T y : ℝ) : ℂ) := by
  set f : ℝ → ℂ := fun t => cexp (t * y * I) * (tri T t : ℂ) with hf
  have hfc : Continuous f := by
    have := (continuous_tri (T := T)); fun_prop
  have hfull : ∫ t, f t = ∫ t in -T..T, f t := by
    rw [intervalIntegral.integral_of_le (by linarith),
      setIntegral_eq_integral_of_forall_compl_eq_zero]
    intro t ht
    simp only [mem_Ioc, not_and_or, not_lt, not_le] at ht
    have : T ≤ |t| := by
      rcases ht with h | h
      · rw [abs_of_neg (by linarith)]; linarith
      · rw [abs_of_pos (by linarith)]; linarith
    simp [hf, tri_eq_zero hT this]
  have hpos : ∀ z : ℝ, ∫ t in (0 : ℝ)..T, cexp (t * z * I) * (tri T t : ℂ)
      = ∫ t in (0 : ℝ)..T, cexp (t * z * I) * ((1 - t / T : ℝ) : ℂ) := fun z => by
    refine intervalIntegral.integral_congr fun t ht => ?_
    rw [uIcc_of_le hT.le] at ht
    simp only [tri_of_nonneg hT ht.1 ht.2]
  have hneg : ∫ t in -T..0, f t
      = ∫ t in (0 : ℝ)..T, cexp (t * (-y : ℝ) * I) * (tri T t : ℂ) := by
    rw [← neg_zero, ← intervalIntegral.integral_comp_neg, neg_zero]
    refine intervalIntegral.integral_congr fun t _ => ?_
    simp only [hf, tri_neg]
    push_cast
    ring_nf
  rw [hfull, ← intervalIntegral.integral_add_adjacent_intervals (b := 0)
    (hfc.intervalIntegrable _ _) (hfc.intervalIntegrable _ _), hneg, hpos, hpos]
  rcases eq_or_ne y 0 with rfl | hy
  · simp only [neg_zero, ofReal_zero, mul_zero, zero_mul, Complex.exp_zero, one_mul,
      integral_half_zero hT, kern, if_true]
    have := Real.pi_pos
    push_cast
    field_simp
    ring
  · rw [integral_half hT hy, integral_half hT (neg_ne_zero.2 hy), kern, if_neg hy]
    have hy' : (y : ℂ) ≠ 0 := by exact_mod_cast hy
    have hT' : (T : ℂ) ≠ 0 := by exact_mod_cast hT.ne'
    have hπ : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_pos.ne'
    have hc : cexp (T * y * I) + cexp (T * (-y : ℝ) * I) = 2 * Real.cos (T * y) := by
      rw [ofReal_cos, Complex.cos]; push_cast; ring_nf
    push_cast at hc ⊢
    field_simp
    ring_nf at hc ⊢
    linear_combination (-I) * hc

end QOU.Observations.QCltEsseenSharpKernel
