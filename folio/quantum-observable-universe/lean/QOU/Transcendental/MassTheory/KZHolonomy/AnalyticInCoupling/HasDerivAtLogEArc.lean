import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke.EArcDerivEq
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke.EArcNeZero
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.HasDerivAtGenPath
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# Logarithms of the weights of a half-turn against a point at rest

Archimedean step: T1 hasDerivAt_log_eArc
-/

set_option autoImplicit false

namespace KZHolonomy

open Complex Set

/-- `log (x - e/2) + log (x + e/2)`, up to a constant, is a primitive of the sum of the weights of
the two moving points against a point at rest. -/
theorem hasDerivAt_log_eArc (x : ℂ) (hx : 3 / 2 ≤ ‖x‖) (t : ℝ) :
    HasDerivAt (fun t : ℝ => log (1 - eArc t / (2 * x)) + log (1 + eArc t / (2 * x)))
      (-(eArc' t / 2) / (x - eArc t / 2) + eArc' t / 2 / (x + eArc t / 2)) t := by
  have hx0 : x ≠ 0 := norm_pos_iff.1 (by linarith)
  have he : ‖eArc t‖ = 1 := by
    have : eArc t = exp ((Real.pi * t : ℝ) * I) := by
      rw [exp_mul_I, ← ofReal_cos, ← ofReal_sin]; rfl
    rw [this, norm_exp_ofReal_mul_I]
  have hy : ‖eArc t / (2 * x)‖ < 1 := by
    rw [norm_div, he, norm_mul, Complex.norm_ofNat, div_lt_one (by linarith)]
    linarith
  have h1 : 1 + eArc t / (2 * x) ∈ slitPlane := mem_slitPlane_of_norm_lt_one hy
  have h2 : 1 - eArc t / (2 * x) ∈ slitPlane := by
    rw [sub_eq_add_neg]
    exact mem_slitPlane_of_norm_lt_one (by rwa [norm_neg])
  have d := (hasDerivAt_eArc t).div_const (2 * x)
  have n1 : x + eArc t / 2 ≠ 0 := by
    have := slitPlane_ne_zero h1
    intro h
    apply this
    field_simp
    linear_combination 2 * h
  have n2 : x - eArc t / 2 ≠ 0 := by
    have := slitPlane_ne_zero h2
    intro h
    apply this
    field_simp
    linear_combination 2 * h
  have e1 : 1 + eArc t / (2 * x) = (x + eArc t / 2) / x := by field_simp
  have e2 : 1 - eArc t / (2 * x) = (x - eArc t / 2) / x := by field_simp
  have k := ((d.const_sub 1).clog_real h2).add ((d.const_add 1).clog_real h1)
  refine k.congr_deriv ?_
  rw [e1, e2]
  congr 1 <;> field_simp

end KZHolonomy
