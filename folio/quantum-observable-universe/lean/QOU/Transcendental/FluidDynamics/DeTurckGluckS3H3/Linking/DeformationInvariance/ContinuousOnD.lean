import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.ContinuousVx
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.ContinuousVy
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.ContinuousOnCb

/-!
# The linking integral of a cone and a curve in `ℝ⁴` does not change under deformations: `continuousOn_d`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance`.

Archimedean step: T2 `continuousOn_d`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

variable {a b : ℝ} (x y : ℝ → E4) (p : E4) (A B D : Coef)

variable {x y p A B D} (hx : Closed4 a x) (hy : Closed4 b y) (hA : ∀ σ, A.f σ 0 = 0) (hB : ∀ σ, B.f σ 1 = 0)
  (h0 : ∀ σ ∈ Icc (0 : ℝ) 1, ∀ ρ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, comb x y p A.f B.f D.f σ ρ s t ≠ 0)

include hx hy h0

lemma continuousOn_d (i : Fin 4) :
    ContinuousOn (![d1 x y p A B D, d2 x y p A B D, d3 x y p A B D, d4 x y p A B D] i) (box a b ×ˢ univ) := by
  have c0 := continuousOn_cb (p := p) hx hy A.cf B.cf D.cf
  have c1 := continuousOn_cb (p := p) hx hy A.cf₁ B.cf₁ D.cf₁
  have c2 := continuousOn_cb (p := p) hx hy A.cf₂ B.cf₂ D.cf₂
  have c12 := continuousOn_cb (p := p) hx hy A.cf₁₂ B.cf₁₂ D.cf₁₂
  have u0 := (continuous_vx A.cf).continuousOn (s := box a b ×ˢ univ)
  have u1 := (continuous_vx A.cf₁).continuousOn (s := box a b ×ˢ univ)
  have u2 := (continuous_vx A.cf₂).continuousOn (s := box a b ×ˢ univ)
  have w0 := (continuous_vy B.cf).continuousOn (s := box a b ×ˢ univ)
  have w1 := (continuous_vy B.cf₁).continuousOn (s := box a b ×ˢ univ)
  have w2 := (continuous_vy B.cf₂).continuousOn (s := box a b ×ˢ univ)
  have n : ∀ m ∈ box a b ×ˢ univ, cb x y p A.f B.f D.f m ≠ 0 := fun m hm => h0 _ hm.1.1 _ hm.1.2.1 _ hm.1.2.2.1 _ hm.1.2.2.2
  fin_cases i
  · exact continuousOn_dang c0 c2 u0 w0 c1 c12 u1 w1 n
  · exact continuousOn_dang c0 c1 u0 w0 c2 c12 u2 w2 n
  · exact continuousOn_dang c0 c1 c2 w0 u0 u1 u2 continuousOn_const n
  · exact continuousOn_dang c0 c1 c2 u0 w0 w1 w2 continuousOn_const n

end QOU.FluidDynamics.S3
