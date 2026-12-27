import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.AnalyticAtRay

/-!
# The median sum of the Type-6 series: `lap_dk_term`

A step of `Type6Median`.

Archimedean step: T2 lap_dk_term
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- One term of the Laplace integral. -/
theorem lap_dk_term (θ : ℝ) (w : ℂ) (m : ℕ) :
    w⁻¹ * ∫ t in Ioi (0 : ℝ),
      lapIntg (fun u => dd m / (I * ((2 * π : ℝ) : ℂ) * m) *
        dk 1 (u / (I * ((2 * π : ℝ) : ℂ) * m))) θ w t =
      w⁻¹ * (dd m * dkLap (ee θ) (2 * π * m * (I / w))) := by
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · simp [dd, lapIntg]
  congr 1
  have hN : 0 < 2 * π * (m : ℝ) := by have := Real.pi_pos; positivity
  have h := integral_comp_mul_left_Ioi (lapIntg (fun u => dd m / (I * ((2 * π : ℝ) : ℂ) * m) *
        dk 1 (u / (I * ((2 * π : ℝ) : ℂ) * m))) θ w) 0 hN
  rw [mul_zero, eq_inv_smul_iff₀ hN.ne', ← integral_smul] at h
  rw [← h, dkLap, ← integral_const_mul]
  refine integral_congr_ae (.of_forall fun t => ?_)
  have h1 := ray_div θ (2 * π * m * t) hm
  rw [mul_div_cancel_left₀ _ hN.ne', aa] at h1
  have h3 : (m : ℂ) ≠ 0 := by exact_mod_cast hm.ne'
  have h2 : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  simp only [lapIntg, real_smul]
  rw [h1, ee_mul]
  have h4 : ee θ * I / w * ((2 * π * m * t : ℝ) : ℂ) = 2 * π * m * (I / w) * ee θ * t := by
    push_cast; ring
  rw [h4]
  push_cast
  have := I_ne_zero
  field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
