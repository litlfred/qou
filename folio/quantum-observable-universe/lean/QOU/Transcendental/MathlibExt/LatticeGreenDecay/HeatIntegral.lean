import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

/-!
# Time integrals of heat kernels

`∫₀^∞ t^(-s p - 1) e^{-a t^(-p)} dt = Γ(s) / (p a^s)`.  For `p = 1` this turns a heat kernel into a power of
the distance; for `p = 1/2` it bounds the error.

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 heat_integral
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open MeasureTheory Set Real

theorem heat_aux {p s a t : ℝ} (ht : t ∈ Ioi (0 : ℝ)) :
    (|-p| * t ^ (-p - 1)) • ((t ^ (-p)) ^ (s - 1) * exp (-(a * t ^ (-p))))
      = |p| * (t ^ (-(s * p) - 1) * exp (-(a * t ^ (-p)))) := by
  have ht : 0 < t := ht
  rw [← rpow_mul ht.le, smul_eq_mul, abs_neg]
  have : t ^ (-(s * p) - 1) = t ^ (-p - 1) * t ^ (-p * (s - 1)) := by
    rw [← rpow_add ht]; congr 1; ring
  rw [this]; ring

/-- The time integral of `t^(-s p - 1) e^{-a t^(-p)}`, and its convergence. -/
theorem heat_integral {p s a : ℝ} (hp : 0 < p) (hs : 0 < s) (ha : 0 < a) :
    IntegrableOn (fun t => t ^ (-(s * p) - 1) * exp (-(a * t ^ (-p)))) (Ioi 0) ∧
      ∫ t in Ioi (0 : ℝ), t ^ (-(s * p) - 1) * exp (-(a * t ^ (-p)))
        = p⁻¹ * ((1 / a) ^ s * Gamma s) := by
  have h1 := integral_comp_rpow_Ioi (fun y => y ^ (s - 1) * exp (-(a * y))) (neg_ne_zero.2 hp.ne')
  rw [integral_rpow_mul_exp_neg_mul_Ioi hs ha, setIntegral_congr_fun measurableSet_Ioi
    fun t ht => heat_aux ht, integral_const_mul, abs_of_pos hp] at h1
  have h2 : IntegrableOn (fun y => y ^ (s - 1) * exp (-(a * y))) (Ioi 0) := by
    by_contra h
    have := integral_rpow_mul_exp_neg_mul_Ioi hs ha
    rw [integral_undef h] at this
    exact (by positivity : (0 : ℝ) < (1 / a) ^ s * Gamma s).ne this
  rw [← integrableOn_Ioi_comp_rpow_iff _ (neg_ne_zero.2 hp.ne'),
    integrableOn_congr_fun (fun t ht => heat_aux ht) measurableSet_Ioi] at h2
  constructor
  · have := h2.const_mul p⁻¹
    refine this.congr (Filter.Eventually.of_forall fun t => ?_)
    simp only [abs_of_pos hp]; field_simp
  · rw [← h1]; field_simp

end LatticeGreenDecay
