import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.HasDerivAtComb2
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.AngZero3
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.AngZero4
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.IntegrableD

/-!
# The linking integral of a cone and a curve in `ℝ⁴` does not change under deformations: `integral_d2`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance`.

Archimedean step: T2 `integral_d2`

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
/-- The integral over `ρ` vanishes, because the form vanishes at both ends. -/
lemma integral_d2 : ∫ q, d2 x y p A B D (par x y q) ∂boxMeas a b = 0 := by
  refine integral_zero_snd (integrable_d hx hy h0 1) ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with σ hσ hi
  refine integral_zero_fst hi ?_
  have q5 := Measure.quasiMeasurePreserving_fst (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  have q6 := Measure.quasiMeasurePreserving_snd (μ := volume.restrict (Ioc (0 : ℝ) a)) (ν := volume.restrict (Ioc 0 b))
  filter_upwards [q5.ae (ae_restrict_mem measurableSet_Ioc), q6.ae (ae_restrict_mem measurableSet_Ioc)] with c hs ht hi
  replace hσ := Ioc_subset_Icc_self hσ
  replace hs := Ioc_subset_Icc_self hs
  replace ht := Ioc_subset_Icc_self ht
  let F : ℝ → ℝ := fun ρ => ang (comb x y p A.f B.f D.f σ ρ c.1 c.2) (comb x y p A.f₁ B.f₁ D.f₁ σ ρ c.1 c.2)
    (A.f σ ρ • deriv x c.1) ((-B.f σ ρ) • deriv y c.2)
  have hd : ∀ ρ ∈ uIcc (0 : ℝ) 1, HasDerivAt F (d2 x y p A B D (par x y (σ, ρ, c))) ρ := fun ρ hρ => by
    rw [uIcc_of_le zero_le_one] at hρ
    exact hasDerivAt_ang (hasDerivAt_comb₂ A.d₂ B.d₂ D.d₂ σ ρ _ _) (hasDerivAt_comb₂ A.d₁₂ B.d₁₂ D.d₁₂ σ ρ _ _)
      ((A.d₂ σ ρ).smul_const _) ((B.d₂ σ ρ).neg.smul_const _) (h0 σ hσ ρ hρ _ hs _ ht)
  rw [← intervalIntegral.integral_of_le zero_le_one, intervalIntegral.integral_eq_sub_of_hasDerivAt hd
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).2 hi)]
  simp only [F, hA, hB, neg_zero, zero_smul, ang_zero₃, ang_zero₄, sub_zero]

end QOU.FluidDynamics.S3
