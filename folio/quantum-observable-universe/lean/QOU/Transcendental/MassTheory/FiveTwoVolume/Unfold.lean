import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Transcendental.MassTheory.FiveTwoVolume.Defs

/-!
# A horizontal side of the contour unfolds to one long integral

Archimedean step: T3 integral_integrand_eq
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex MeasureTheory Finset

/-- **Unfolding.** If `edge = k U` on the segment of height `h` over `[-1/2, 1/2]`, and `U (z + 1) = U z · step (z + 1)` at this height, then the
integral of `integrand` over the segment is the integral of `k U/(w - 1)` over a segment of length `N`. -/
theorem integral_integrand_eq {N : ℕ} {h : ℝ} (hh : h ≠ 0) {k : ℂ} {U : ℂ → ℂ} (hU : Continuous fun x : ℝ => U (x + h * I))
    (he : ∀ x : ℝ, -(1 / 2) ≤ x → x ≤ 1 / 2 → edge N (x + h * I) = k * U (x + h * I))
    (hs : ∀ z : ℂ, z.im = h → U (z + 1) = U z * step N (z + 1)) :
    ∫ x : ℝ in (-(1 / 2))..(1 / 2), integrand N (x + h * I) =
      k * ∫ x : ℝ in (-(1 / 2))..(N - 1 / 2), U (x + h * I) / (cexp (2 * Real.pi * I * (x + h * I)) - 1) := by
  let T : ℝ → ℂ := fun x => U (x + h * I) / (cexp (2 * Real.pi * I * (x + h * I)) - 1)
  have hne : ∀ x : ℝ, cexp (2 * Real.pi * I * (x + h * I)) - 1 ≠ 0 := fun x h0 => by
    have h1 := congrArg norm (sub_eq_zero.1 h0)
    rw [norm_exp, norm_one, Real.exp_eq_one_iff] at h1
    have : (2 * Real.pi * I * (x + h * I)).re = -(2 * Real.pi * h) := by
      rw [show 2 * Real.pi * I * (x + h * I) = ((2 * Real.pi : ℝ) : ℂ) * (I * (x + h * I)) by push_cast; ring, re_ofReal_mul]; simp
    rw [this, neg_eq_zero] at h1
    exact hh ((mul_eq_zero.1 h1).resolve_left (by positivity))
  have cT : Continuous T := hU.div (by fun_prop) hne
  have hprod : ∀ (l : ℕ) (z : ℂ), z.im = h → U z * ∏ j ∈ range l, step N (z + (j + 1)) = U (z + l) := fun l z hz => by
    induction l with
    | zero => simp
    | succ l ih =>
      rw [prod_range_succ, ← mul_assoc, ih, ← add_assoc, ← hs (z + l) (by simpa using hz)]
      push_cast; congr 1; ring
  have h1 : ∫ x : ℝ in (-(1 / 2))..(1 / 2), integrand N (x + h * I) = ∫ x : ℝ in (-(1 / 2))..(1 / 2), k * ∑ l ∈ range N, T (x + l) := by
    refine intervalIntegral.integral_congr fun x hx => ?_
    rw [Set.uIcc_of_le (by norm_num)] at hx
    simp only [integrand, poly, T]
    rw [he x hx.1 hx.2, mul_sum, mul_sum, sum_div]
    refine sum_congr rfl fun l _ => ?_
    have e1 : ((x + (l : ℝ) : ℝ) : ℂ) + h * I = (x + h * I) + l := by push_cast; ring
    rw [e1, ← hprod l _ (by simp), mul_add (2 * Real.pi * I) (x + h * I) (l : ℂ), exp_add, mul_comm (2 * Real.pi * I) (l : ℂ), exp_nat_mul_two_pi_mul_I, mul_one]
    ring
  rw [h1, intervalIntegral.integral_const_mul, intervalIntegral.integral_finset_sum (f := fun (l : ℕ) (x : ℝ) => T (x + l))
    fun l _ => (cT.comp (by fun_prop : Continuous fun x : ℝ => x + l)).intervalIntegrable _ _]
  congr 1
  have h2 := intervalIntegral.sum_integral_adjacent_intervals (f := T) (a := fun k : ℕ => (k : ℝ) - 1 / 2) (n := N) (μ := volume)
    fun k _ => cT.intervalIntegrable _ _
  simp only [Nat.cast_zero, zero_sub] at h2
  rw [← h2]
  refine sum_congr rfl fun l _ => ?_
  rw [intervalIntegral.integral_comp_add_right (fun x => T x)]
  congr 1 <;> push_cast <;> ring

end QOU.Mass.FiveTwoVolume
