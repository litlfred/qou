import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.HasDerivAtComb1
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.Derivs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.IntegrableD
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.IntegralD3
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.IntegralD4
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.IntegralD2

/-!
# The linking integral of a cone and a curve in `ℝ⁴` does not change under deformations: `coneInt_deform`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance`.

Archimedean step: T2 `coneInt_deform`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

variable {a b : ℝ} (x y : ℝ → E4) (p : E4) (A B D : Coef)

variable {x y p A B D} (hx : Closed4 a x) (hy : Closed4 b y) (hA : ∀ σ, A.f σ 0 = 0) (hB : ∀ σ, B.f σ 1 = 0)
  (h0 : ∀ σ ∈ Icc (0 : ℝ) 1, ∀ ρ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, comb x y p A.f B.f D.f σ ρ s t ≠ 0)

include hx hy h0

include hA hB in
/-- **The integral of the angular form over a cone and a curve does not change under a deformation.** -/
theorem coneInt_deform :
    ∫ q, coneForm x y p A B D 0 q ∂coneMeas a b = ∫ q, coneForm x y p A B D 1 q ∂coneMeas a b := by
  have i1 : Integrable (fun q => d1 x y p A B D (par x y q)) (boxMeas a b) := integrable_d hx hy h0 0
  have i2 : Integrable (fun q => d2 x y p A B D (par x y q)) (boxMeas a b) := integrable_d hx hy h0 1
  have i3 : Integrable (fun q => d3 x y p A B D (par x y q)) (boxMeas a b) := integrable_d hx hy h0 2
  have i4 : Integrable (fun q => d4 x y p A B D (par x y q)) (boxMeas a b) := integrable_d hx hy h0 3
  have hm := fun c : ℝ => ae_restrict_mem (μ := volume) (measurableSet_Ioc (a := (0 : ℝ)) (b := c))
  have q3 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q4 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) 1))
    (ν := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))
  have q5 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have q6 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have hc : ∀ᵐ c ∂coneMeas a b, c.1 ∈ Icc (0 : ℝ) 1 ∧ c.2.1 ∈ Icc 0 a ∧ c.2.2 ∈ Icc 0 b := by
    filter_upwards [q3.ae (hm 1), q4.ae (q5.ae (hm a)), q4.ae (q6.ae (hm b))] with c h1 h2 h3
    exact ⟨Ioc_subset_Icc_self h1, Ioc_subset_Icc_self h2, Ioc_subset_Icc_self h3⟩
  -- the sum of the four integrals
  have e1 : ∫ q, d1 x y p A B D (par x y q) ∂boxMeas a b = 0 := by
    have e : ∫ q, (d2 x y p A B D (par x y q) - d3 x y p A B D (par x y q) + d4 x y p A B D (par x y q)) ∂boxMeas a b = 0 := by
      refine (integral_add (i2.sub i3) i4).trans ?_
      rw [integral_d4 hx hy h0, add_zero]
      refine (integral_sub i2 i3).trans ?_
      rw [integral_d2 hx hy hA hB h0, integral_d3 hx hy h0, sub_zero]
    rw [← e]
    refine integral_congr_ae ?_
    have r1 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) 1)) (ν := coneMeas a b)
    have r2 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) 1)) (ν := coneMeas a b)
    filter_upwards [r1.ae (hm 1), r2.ae hc] with q h1 h2
    have h3 := derivs (h0 q.1 (Ioc_subset_Icc_self h1) q.2.1 h2.1 q.2.2.1 h2.2.1 q.2.2.2 h2.2.2)
    linarith
  -- the integral over `σ`
  have hz : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have ho : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have e2 : ∫ c, (coneForm x y p A B D 1 c - coneForm x y p A B D 0 c) ∂coneMeas a b = 0 := by
    refine Eq.trans ?_ ((integral_prod_symm _ i1).symm.trans e1)
    refine integral_congr_ae ?_
    filter_upwards [hc, i1.prod_left_ae] with c h1 hi
    have hd : ∀ σ ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun σ => coneForm x y p A B D σ c) (d1 x y p A B D (par x y (σ, c))) σ :=
      fun σ hσ => by
        rw [uIcc_of_le zero_le_one] at hσ
        exact hasDerivAt_ang (hasDerivAt_comb₁ A.d₁ B.d₁ D.d₁ σ _ _ _) (hasDerivAt_comb₁ A.d₂₁ B.d₂₁ D.d₂₁ σ _ _ _)
          ((A.d₁ σ _).smul_const _) ((B.d₁ σ _).neg.smul_const _) (h0 σ hσ _ h1.1 _ h1.2.1 _ h1.2.2)
    exact (intervalIntegral.integral_eq_sub_of_hasDerivAt hd
      ((intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).2 hi)).symm.trans (intervalIntegral.integral_of_le zero_le_one)
  rw [integral_sub (integrable_coneForm hx hy h0 ho) (integrable_coneForm hx hy h0 hz), sub_eq_zero] at e2
  exact e2.symm

end QOU.FluidDynamics.S3
