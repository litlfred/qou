import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.Defs

/-!
# The kernels of the linking integrals as integrals over a segment: `integral_flat`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel`.

Archimedean step: T2 `integral_flat`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.Core.ConeQuadratic

namespace QOU.FluidDynamics.S3

/-- The integral that gives Gauss's kernel. -/
lemma integral_flat {w : ℝ} (hw : 0 < w) :
    ∫ ρ in (0 : ℝ)..1, (2 * ρ * (1 - ρ)) ^ 2 * (1 + (2 * ρ - 1) ^ 2) / ((2 * ρ * (1 - ρ)) ^ 2 * w ^ 2 + (2 * ρ - 1) ^ 2) ^ 2 =
      π / (2 * w ^ 3) := by
  have hq : ∀ ρ : ℝ, (2 * ρ * (1 - ρ)) ^ 2 * w ^ 2 + (2 * ρ - 1) ^ 2 ≠ 0 := fun ρ h => by
    have h1 : 2 * ρ - 1 = 0 := by nlinarith [sq_nonneg (2 * ρ * (1 - ρ) * w), sq_nonneg (2 * ρ - 1)]
    have h2 : ρ = 1 / 2 := by linarith
    rw [h2] at h; norm_num at h; exact hw.ne' h
  have hr : ∀ ρ : ℝ, HasDerivAt (fun ρ => (2 * ρ - 1) * (2 * ρ * (1 - ρ)) / (2 * w ^ 2 *
      ((2 * ρ * (1 - ρ)) ^ 2 * w ^ 2 + (2 * ρ - 1) ^ 2))) ((2 * ρ * (1 - ρ)) ^ 2 * (1 + (2 * ρ - 1) ^ 2) /
        ((2 * ρ * (1 - ρ)) ^ 2 * w ^ 2 + (2 * ρ - 1) ^ 2) ^ 2 -
      1 / (2 * w ^ 3) * (w * (1 + (2 * ρ - 1) ^ 2) / ((2 * ρ * (1 - ρ)) ^ 2 * w ^ 2 + (2 * ρ - 1) ^ 2))) ρ := fun ρ => by
    have i := hasDerivAt_id ρ
    have j := i.const_sub 1
    have m := (i.const_mul 2).mul j
    have k := (i.const_mul 2).sub_const 1
    refine ((k.mul m).div ((((m.pow 2).mul_const (w ^ 2)).add (k.pow 2)).const_mul (2 * w ^ 2))
      (mul_ne_zero (by positivity) (hq ρ))).congr_deriv ?_
    have := hq ρ
    simp only [id, Pi.add_apply, Pi.mul_apply, Pi.pow_apply]
    field_simp
    ring
  have ha : ∀ ρ ∈ Ioo (0 : ℝ) 1, HasDerivAt (fun ρ => arctan ((2 * ρ - 1) / (2 * ρ * (1 - ρ) * w)))
      (w * (1 + (2 * ρ - 1) ^ 2) / ((2 * ρ * (1 - ρ)) ^ 2 * w ^ 2 + (2 * ρ - 1) ^ 2)) ρ := fun ρ hρ => by
    have i := hasDerivAt_id ρ
    have j := i.const_sub 1
    have m := ((i.const_mul 2).mul j).mul_const w
    have k := (i.const_mul 2).sub_const 1
    have hρ₀ := hρ.1.ne'
    have hρ₁ := (sub_pos.2 hρ.2).ne'
    have h1 : 2 * ρ * (1 - ρ) * w ≠ 0 := (mul_pos (mul_pos (mul_pos two_pos hρ.1) (sub_pos.2 hρ.2)) hw).ne'
    refine (k.div m h1).arctan.congr_deriv ?_
    have := hq ρ
    have h5 : 1 + ((2 * ρ - 1) / (2 * ρ * (1 - ρ) * w)) ^ 2 =
        ((2 * ρ * (1 - ρ)) ^ 2 * w ^ 2 + (2 * ρ - 1) ^ 2) / (2 * ρ * (1 - ρ) * w) ^ 2 := by
      rw [div_pow, eq_div_iff (pow_ne_zero 2 h1), add_mul, div_mul_cancel₀ _ (pow_ne_zero 2 h1)]; ring
    simp only [id, Pi.mul_apply, Pi.div_apply]
    rw [h5]
    field_simp
    ring
  have m0 : ∀ e : ℝ, e = 0 ∨ e = 1 → ∀ F : Filter ℝ, F ≤ 𝓝 e → (∀ᶠ ρ in F, ρ ∈ Ioo (0 : ℝ) 1) →
      Tendsto (fun ρ : ℝ => 2 * ρ * (1 - ρ) * w) F (𝓝[>] 0) := fun e he F hF hI => by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : ContinuousAt (fun ρ : ℝ => 2 * ρ * (1 - ρ) * w) e := by fun_prop
      have h2 := this.tendsto.mono_left hF
      rcases he with rfl | rfl <;> simpa using h2
    · filter_upwards [hI] with ρ hρ using mul_pos (mul_pos (mul_pos two_pos hρ.1) (sub_pos.2 hρ.2)) hw
  have t1 : Tendsto (fun ρ => arctan ((2 * ρ - 1) / (2 * ρ * (1 - ρ) * w))) (𝓝[<] 1) (𝓝 (π / 2)) := by
    refine (tendsto_nhds_of_tendsto_nhdsWithin tendsto_arctan_atTop).comp ?_
    have h1 : Tendsto (fun ρ : ℝ => 2 * ρ - 1) (𝓝[<] 1) (𝓝 1) := by
      have : ContinuousAt (fun ρ : ℝ => 2 * ρ - 1) 1 := by fun_prop
      have h2 := this.tendsto.mono_left (nhdsWithin_le_nhds (s := Iio 1))
      norm_num at h2; exact h2
    simpa only [div_eq_mul_inv, Pi.inv_apply] using h1.pos_mul_atTop one_pos
      (m0 1 (Or.inr rfl) _ nhdsWithin_le_nhds (Ioo_mem_nhdsLT zero_lt_one)).inv_tendsto_nhdsGT_zero
  have t0 : Tendsto (fun ρ => arctan ((2 * ρ - 1) / (2 * ρ * (1 - ρ) * w))) (𝓝[>] 0) (𝓝 (-(π / 2))) := by
    refine (tendsto_nhds_of_tendsto_nhdsWithin tendsto_arctan_atBot).comp ?_
    have h1 : Tendsto (fun ρ : ℝ => 2 * ρ - 1) (𝓝[>] 0) (𝓝 (-1)) := by
      have : ContinuousAt (fun ρ : ℝ => 2 * ρ - 1) 0 := by fun_prop
      have h2 := this.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi 0))
      norm_num at h2; exact h2
    simpa only [div_eq_mul_inv, Pi.inv_apply] using h1.neg_mul_atTop (by norm_num)
      (m0 0 (Or.inl rfl) _ nhdsWithin_le_nhds (Ioo_mem_nhdsGT zero_lt_one)).inv_tendsto_nhdsGT_zero
  have hd := fun ρ (hρ : ρ ∈ Ioo (0 : ℝ) 1) => (hr ρ).add ((ha ρ hρ).const_mul (1 / (2 * w ^ 3)))
  simp only [sub_add_cancel] at hd
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt_of_tendsto (zero_lt_one' ℝ) hd
    (ContinuousOn.intervalIntegrable (ContinuousOn.div (by fun_prop) (by fun_prop) fun ρ _ => pow_ne_zero 2 (hq ρ)))
    (((hr 0).continuousAt.tendsto.mono_left nhdsWithin_le_nhds).add (t0.const_mul _))
    (((hr 1).continuousAt.tendsto.mono_left nhdsWithin_le_nhds).add (t1.const_mul _))]
  field_simp
  ring

end QOU.FluidDynamics.S3
