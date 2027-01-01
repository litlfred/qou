import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Resurgent.LapAsymptotic

/-!
# McSpirit–Rolen, Corollary 1.6 (c): `isAsymptoticAt_type6`

A step of `Type6Resurgent`.

Archimedean step: T2 isAsymptoticAt_type6
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- **The series is the asymptotic expansion** of the function without its singular part. -/
theorem isAsymptoticAt_type6 :
    IsAsymptoticAt (fun z => type6 z - type6Singular z) 0 type6Series := by
  refine isAsymptoticAt_of_large 1 fun N hN => ?_
  have hpi := Real.pi_pos
  have c1 : 0 < Real.cos (π / 4) := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have c2 : Real.cos (3 * π / 4) < 0 :=
    Real.cos_neg_of_pi_div_two_lt_of_lt (by linarith) (by linarith)
  have s1 : 0 < Real.sin (π / 4) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have s2 : 0 < Real.sin (3 * π / 4) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have h1 := ((lap_asymptotic hN c1.ne' s1).add (lap_asymptotic hN c2.ne s2)).const_mul_left
    (4 * I / π / 2)
  refine h1.congr' ?_ .rfl
  filter_upwards [self_mem_nhdsWithin] with t ht
  have ht : (0 : ℝ) < t := ht
  have him : 0 < (I * (t : ℂ)).im := by simpa using ht
  have harg : (I * (t : ℂ)).arg = π / 2 := by
    rw [mul_comm, arg_real_mul _ ht, arg_I]
  have e1 := lap_type6_eq (θ := π / 4) him (by
    rw [harg]; exact Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩) c1.ne'
  have e2 := lap_type6_eq (θ := 3 * π / 4) him (by
    rw [harg]; exact Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩) c2.ne
  rw [if_pos c1] at e1; rw [if_neg c2.not_gt] at e2
  have e3 : ((0 : ℝ) : ℂ) + I * t = I * t := by simp
  simp only [e3]
  rw [type6_sub_singular him, e1, e2]
  have e4 : ∑ n ∈ Finset.range N, PowerSeries.coeff n type6Series * (I * t) ^ n =
      4 * I / π * ∑ n ∈ Finset.range N, n.factorial * cc n * (I * t) ^ n := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun n _ => by rw [type6Series, PowerSeries.coeff_mk]; ring
  rw [e4]; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
