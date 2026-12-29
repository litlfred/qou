import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.DivisorLaplace.NormDkLapLe

/-!
# Divisor sums of a Laplace integral: `dkLap_eq`

A step of `DivisorLaplace`.

Archimedean step: T2 dkLap_eq
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)
open MathlibExt.EisensteinHalf

/-- The terms of the partial fraction expansion are rescaled Laplace integrals. -/
theorem dkLap_eq {e : ℂ} (hn : ‖e‖ = 1) (he : e.im ≠ 0) (A : ℂ) (j : ℕ) :
    dkLap e (2 * Real.pi * (j + 1) * A) =
      ∫ s in Ioi (0 : ℝ), exp (-(A * e * s)) * cotRay e j s * e := by
  have hN : 0 < 2 * Real.pi * ((j : ℝ) + 1) := by have := Real.pi_pos; positivity
  have h := integral_comp_mul_left_Ioi
    (fun s : ℝ => exp (-(A * e * s)) * cotRay e j s * e) 0 hN
  rw [mul_zero] at h
  have hN0 : (2 * Real.pi * ((j : ℂ) + 1)) ≠ 0 := by exact_mod_cast hN.ne'
  rw [eq_inv_smul_iff₀ hN.ne', ← integral_smul] at h
  rw [← h, dkLap]
  refine integral_congr_ae (.of_forall fun t => ?_)
  have h0 : 0 < |e.im| := abs_pos.2 he
  have h1 : (1 : ℂ) ^ 2 - (t * e) ^ 2 ≠ 0 := by
    have := den_lower (e := e) (s := t) one_pos hn
    push_cast at this
    exact norm_pos_iff.1 (lt_of_lt_of_le (by positivity) this)
  have h2 : (2 * Real.pi * ((j : ℂ) + 1)) ^ 2 - (2 * Real.pi * ((j : ℂ) + 1) * t * e) ^ 2 ≠ 0 := by
    have : (2 * Real.pi * ((j : ℂ) + 1)) ^ 2 - (2 * Real.pi * ((j : ℂ) + 1) * t * e) ^ 2 =
      (2 * Real.pi * ((j : ℂ) + 1)) ^ 2 * (1 ^ 2 - (t * e) ^ 2) := by ring
    rw [this]; exact mul_ne_zero (pow_ne_zero _ hN0) h1
  simp only [real_smul, cotRay]
  have h5 : dk 1 (t * e) = 2 * (t * e) / (1 ^ 2 - (t * e) ^ 2) :=
    MathlibExt.OddGeometricKernel.kernel_eq
      (mul_inv_cancel₀ fun h => h1 (by linear_combination (1 + t * e) * h))
      (mul_inv_cancel₀ fun h => h1 (by linear_combination (1 - t * e) * h)) (mul_inv_cancel₀ h1)
  rw [h5]
  push_cast
  have h3 : A * e * (2 * Real.pi * ((j : ℂ) + 1) * t) = 2 * Real.pi * (j + 1) * A * e * t := by ring
  rw [h3]
  generalize exp (-(2 * Real.pi * (j + 1) * A * e * t)) = E
  generalize (2 * Real.pi * ((j : ℂ) + 1)) = N at *
  have h4 : N ^ 2 - (N * t * e) ^ 2 = N ^ 2 * (1 ^ 2 - (t * e) ^ 2) := by ring
  rw [h4]
  generalize (1 : ℂ) ^ 2 - (t * e) ^ 2 = D at *
  field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
