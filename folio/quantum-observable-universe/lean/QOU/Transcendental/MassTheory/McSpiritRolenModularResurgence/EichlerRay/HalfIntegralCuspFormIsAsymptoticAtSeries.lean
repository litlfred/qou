import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerRay.HalfIntegralCuspFormExistsBNe

/-!
# `HalfIntegralCuspForm.isAsymptoticAt_series`

A step of `EichlerRay`.

Archimedean step: T2 HalfIntegralCuspForm.isAsymptoticAt_series
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum Asymptotics
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- The asymptotic series of the Eichler integral at `-d/c`. -/
noncomputable def HalfIntegralCuspForm.series (γ : SL2Z) : PowerSeries ℂ :=
  raySeries (F.at ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ)) ((m : ℝ) - 3 / 2) (2 / medConst ((m : ℝ) - 3 / 2))

/-- The expansion of the Eichler integral. -/
theorem HalfIntegralCuspForm.isAsymptoticAt_series {γ : SL2Z} (hγ : γ ∈ Gamma0 N) (hc : γ.c ≠ 0) :
    IsAsymptoticAt F.eichler (-(γ.d / γ.c : ℝ)) (F.series γ) := by
  have hG : RayDecay (F.at ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ)) := by
    rw [show ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) = (-((γ.d : ℂ) / γ.c)) by push_cast; rfl]
    exact F.rayDecay_cusp hγ hc
  have hM := medConst_ne m
  have habs : |(m : ℝ) - 3 / 2| ≤ ((m + 2 : ℕ) : ℝ) := by
    have := m.cast_nonneg (α := ℝ)
    rw [abs_le]; push_cast; constructor <;> linarith
  refine isAsymptoticAt_of_large (m + 2) fun k hk => ?_
  have hp : |(m : ℝ) - 3 / 2| ≤ k := habs.trans (by exact_mod_cast hk)
  have hpi := Real.pi_pos
  have r1 := ray_asymptotic hG hp (β := π / 4) (by positivity) (by linarith) (by
    rw [show π / 2 - π / 4 = π / 4 by ring]
    exact (Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)).ne')
  have r2 := ray_asymptotic hG hp (β := 3 * π / 4) (by positivity) (by linarith) (by
    rw [show π / 2 - 3 * π / 4 = -(π / 4) by ring, Real.sin_neg, neg_ne_zero]
    exact (Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)).ne')
  refine ((r1.add r2).const_mul_left (medConst ((m : ℝ) - 3 / 2))⁻¹).congr' ?_ (EventuallyEq.refl _
      _)
  filter_upwards [self_mem_nhdsWithin] with t ht
  have ht' : (0 : ℝ) < t := ht
  have harg : (I * t : ℂ).arg = π / 2 := by rw [mul_comm, arg_real_mul _ ht', arg_I]
  have h1 := F.ray_add_ray_eq hG (w := I * t) (by simpa using ht') (b₁ := π / 4) (b₂ := 3 * π / 4)
    (by positivity) (by rw [harg]; linarith) (by rw [harg]; linarith) (by linarith)
  have h2 : ∑ n ∈ Finset.range k, PowerSeries.coeff n (F.series γ) * (I * t) ^ n =
      2 / medConst ((m : ℝ) - 3 / 2) * ∑ n ∈ Finset.range k, bc ((m : ℝ) - 3 / 2) n *
        moment (F.at ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ)) ((m : ℝ) - 3 / 2) n * (I * t) ^ n := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [HalfIntegralCuspForm.series, raySeries, PowerSeries.coeff_mk]; ring
  rw [h2]
  linear_combination (medConst ((m : ℝ) - 3 / 2))⁻¹ * h1 +
    F.eichler (((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) + I * t) * inv_mul_cancel₀ hM

end QOU.MassTheory.McSpiritRolenModularResurgence
