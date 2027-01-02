import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.HasDerivAtComb4
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.IntegrableD

/-!
# The linking integral of a cone and a curve in `ℝ⁴` does not change under deformations: `integral_d4`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance`.

Archimedean step: T2 `integral_d4`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

variable {a b : ℝ} (x y : ℝ → E4) (p : E4) (A B D : Coef)

variable {x y p A B D} (hx : Closed4 a x) (hy : Closed4 b y) (hA : ∀ σ, A.f σ 0 = 0) (hB : ∀ σ, B.f σ 1 = 0)
  (h0 : ∀ σ ∈ Icc (0 : ℝ) 1, ∀ ρ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, comb x y p A.f B.f D.f σ ρ s t ≠ 0)

include hx hy h0

/-- The integral over `t` vanishes. -/
lemma integral_d4 : ∫ q, d4 x y p A B D (par x y q) ∂boxMeas a b = 0 := by
  refine integral_zero_snd (integrable_d hx hy h0 3) ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with σ hσ hi
  refine integral_zero_snd hi ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with ρ hρ hi
  refine integral_zero_snd hi ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with s hs hi
  replace hσ := Ioc_subset_Icc_self hσ
  replace hρ := Ioc_subset_Icc_self hρ
  replace hs := Ioc_subset_Icc_self hs
  refine hy.integral_deriv (F := fun t => ang (comb x y p A.f B.f D.f σ ρ s t) (comb x y p A.f₁ B.f₁ D.f₁ σ ρ s t)
    (comb x y p A.f₂ B.f₂ D.f₂ σ ρ s t) (A.f σ ρ • deriv x s)) ?_ ?_ (fun t ht h1 => ?_) hi
  · have c := fun {f g h : ℝ → ℝ → ℝ} (hf : Continuous fun q : ℝ × ℝ => f q.1 q.2) (hg : Continuous fun q : ℝ × ℝ => g q.1 q.2)
        (hh : Continuous fun q : ℝ × ℝ => h q.1 q.2) =>
      continuousOn_comb (x := x) (y := y) (p := p) (S := Icc 0 b) hf hg hh (σ := fun _ : ℝ => σ) (ρ := fun _ => ρ) (s := fun _ => s)
        (t := id) continuous_const continuous_const continuousOn_const hy.cont
    exact continuousOn_ang (c A.cf B.cf D.cf) (c A.cf₁ B.cf₁ D.cf₁) (c A.cf₂ B.cf₂ D.cf₂) continuousOn_const
      fun t ht => h0 σ hσ ρ hρ s hs t ht
  · simp only [comb, hy.closed]
  · exact hasDerivAt_ang (hasDerivAt_comb₄ _ _ _ σ ρ s h1) (hasDerivAt_comb₄ _ _ _ σ ρ s h1) (hasDerivAt_comb₄ _ _ _ σ ρ s h1)
      (hasDerivAt_const t _) (h0 σ hσ ρ hρ s hs t (Ioo_subset_Icc_self ht))

end QOU.FluidDynamics.S3
