import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.Dot4Smul

/-!
# The kernels of the linking integrals as integrals over a segment: `coneK_smul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel`.

Archimedean step: T2 `coneK_smul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.Core.ConeQuadratic

namespace QOU.FluidDynamics.S3

/-- `coneK` is homogeneous of degree `-2` in each vector. -/
lemma coneK_smul {l m : ℝ} (hl : 0 < l) (hm : 0 < m) {A B : E4} (h0 : ∀ ρ ∈ Icc (0 : ℝ) 1, ρ • A - (1 - ρ) • B ≠ 0) :
    l ^ 2 * m ^ 2 * coneK (l • A) (m • B) = coneK A B := by
  let d : ℝ → ℝ := fun ρ => l * ρ + m * (1 - ρ)
  let u : ℝ → ℝ := fun ρ => l * ρ / d ρ
  have hd : ∀ ρ ∈ Icc (0 : ℝ) 1, 0 < d ρ := fun ρ hρ => by
    rcases hρ.1.eq_or_lt with h | h
    · simp only [d, ← h]; linarith
    · have := mul_pos hl h
      have := mul_nonneg hm.le (sub_nonneg.2 hρ.2)
      simp only [d]; linarith
  have hu : ∀ ρ ∈ Icc (0 : ℝ) 1, u ρ ∈ Icc (0 : ℝ) 1 := fun ρ hρ => by
    refine ⟨div_nonneg (mul_nonneg hl.le hρ.1) (hd ρ hρ).le, (div_le_one (hd ρ hρ)).2 ?_⟩
    have := mul_nonneg hm.le (sub_nonneg.2 hρ.2)
    simp only [d]; linarith
  have h1 : ∀ ρ ∈ uIcc (0 : ℝ) 1, HasDerivAt u (l * m / d ρ ^ 2) ρ := fun ρ hρ => by
    rw [uIcc_of_le zero_le_one] at hρ
    have e1 : HasDerivAt d (l - m) ρ := by
      refine (((hasDerivAt_id ρ).const_mul l).add (((hasDerivAt_id ρ).const_sub 1).const_mul m)).congr_deriv ?_
      ring
    refine (((hasDerivAt_id ρ).const_mul l).div e1 (hd ρ hρ).ne').congr_deriv ?_
    simp only [d, id]
    ring
  have hc : ContinuousOn d (uIcc 0 1) := by fun_prop
  have h2 := intervalIntegral.integral_comp_mul_deriv'' (f := u) (f' := fun ρ => l * m / d ρ ^ 2)
    (g := fun ρ => ρ * (1 - ρ) / dot4 (ρ • A - (1 - ρ) • B) (ρ • A - (1 - ρ) • B) ^ 2) (a := 0) (b := 1)
    (fun ρ hρ => (h1 ρ hρ).continuousAt.continuousWithinAt)
    (fun ρ hρ => (h1 ρ (Ioo_subset_Icc_self hρ)).hasDerivWithinAt)
    (continuousOn_const.div (hc.pow 2) fun ρ hρ => pow_ne_zero 2 (hd ρ (by rwa [uIcc_of_le zero_le_one] at hρ)).ne') ?_
  · have e0 : u 0 = 0 := by simp [u]
    have e1 : u 1 = 1 := by simp [u, d, hl.ne']
    rw [e0, e1] at h2
    rw [coneK, coneK, ← h2, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun ρ hρ => ?_
    rw [uIcc_of_le zero_le_one] at hρ
    have hdρ := (hd ρ hρ).ne'
    have e : ρ • l • A - (1 - ρ) • m • B = d ρ • (u ρ • A - (1 - u ρ) • B) := by
      have e2 : d ρ * u ρ = l * ρ := mul_div_cancel₀ _ hdρ
      have e3 : d ρ * (1 - u ρ) = m * (1 - ρ) := by rw [mul_sub, e2]; simp only [d]; ring
      rw [smul_sub, smul_smul, smul_smul, smul_smul, smul_smul, e2, e3, mul_comm l, mul_comm m]
    have hn := dot4_self_ne (h0 (u ρ) (hu ρ hρ))
    have e4 : u ρ * (1 - u ρ) = l * ρ * (m * (1 - ρ)) / d ρ ^ 2 := by
      have : 1 - u ρ = m * (1 - ρ) / d ρ := by
        rw [eq_div_iff hdρ, sub_mul, div_mul_cancel₀ _ hdρ]; simp only [d]; ring
      rw [this]; change l * ρ / d ρ * _ = _; rw [div_mul_div_comm, sq]
    simp only [Function.comp]
    rw [e, dot4_smul, e4]
    field_simp
  · refine ContinuousOn.div (by fun_prop) (ContinuousOn.pow ?_ 2) ?_
    · unfold dot4; fun_prop
    · rintro _ ⟨ρ, hρ, rfl⟩
      rw [uIcc_of_le zero_le_one] at hρ
      exact pow_ne_zero 2 (dot4_self_ne (h0 _ (hu ρ hρ)))

end QOU.FluidDynamics.S3
