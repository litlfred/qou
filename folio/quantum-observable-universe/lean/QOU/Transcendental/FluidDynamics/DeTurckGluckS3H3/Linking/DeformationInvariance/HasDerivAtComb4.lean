import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.Defs

/-!
# The linking integral of a cone and a curve in `ℝ⁴` does not change under deformations: `hasDerivAt_comb₄`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance`.

Archimedean step: T2 `hasDerivAt_comb₄`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

variable {a b : ℝ} (x y : ℝ → E4) (p : E4) (A B D : Coef)

variable {x y p A B D} (hx : Closed4 a x) (hy : Closed4 b y) (hA : ∀ σ, A.f σ 0 = 0) (hB : ∀ σ, B.f σ 1 = 0)
  (h0 : ∀ σ ∈ Icc (0 : ℝ) 1, ∀ ρ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, comb x y p A.f B.f D.f σ ρ s t ≠ 0)

section Pointwise

lemma hasDerivAt_comb₄ (f g h : ℝ → ℝ → ℝ) (σ ρ s : ℝ) {t : ℝ} {y' : E4} (ht : HasDerivAt y y' t) :
    HasDerivAt (fun t => comb x y p f g h σ ρ s t) ((-g σ ρ) • y') t := by
  rw [neg_smul]
  exact ((ht.const_smul (g σ ρ)).const_sub _).add_const _

end Pointwise

end QOU.FluidDynamics.S3
