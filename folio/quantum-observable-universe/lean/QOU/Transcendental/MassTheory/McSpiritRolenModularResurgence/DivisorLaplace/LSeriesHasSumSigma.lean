import MathlibExt.OddGeometricKernel
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.ModularRay
import QOU.Transcendental.MathlibExt.EisensteinHalf.CotLaplace
import Mathlib.NumberTheory.LSeries.Dirichlet

/-!
# Divisor sums of a Laplace integral: `lSeriesHasSum_sigma`

A step of `DivisorLaplace`.

Archimedean step: T2 lSeriesHasSum_sigma
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)
open MathlibExt.EisensteinHalf

theorem lSeriesHasSum_sigma {s : ℂ} (hs : 1 < s.re) :
    LSeriesHasSum (fun n => (ArithmeticFunction.sigma 0 n : ℂ)) s
      (riemannZeta s * riemannZeta s) := by
  have h1 := ArithmeticFunction.LSeriesHasSum_zeta hs
  have h2 := h1.convolution h1
  have e : LSeries.convolution (fun n => (ArithmeticFunction.zeta n : ℂ))
      (fun n => (ArithmeticFunction.zeta n : ℂ)) =
      fun n => (ArithmeticFunction.sigma 0 n : ℂ) := by
    funext n
    rw [LSeries.convolution_def]
    simp only
    rw [Finset.sum_congr rfl fun p hp => by
      obtain ⟨h3, h4⟩ := Nat.ne_zero_of_mem_divisorsAntidiagonal hp
      rw [ArithmeticFunction.zeta_apply_ne h3, ArithmeticFunction.zeta_apply_ne h4]]
    rw [ArithmeticFunction.sigma_zero_apply, ← Nat.map_div_right_divisors, Finset.sum_map]
    simp
  rwa [e] at h2

end QOU.MassTheory.McSpiritRolenModularResurgence
