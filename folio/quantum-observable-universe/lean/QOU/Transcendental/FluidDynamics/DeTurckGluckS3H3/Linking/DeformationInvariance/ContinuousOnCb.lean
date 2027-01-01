import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.Defs

/-!
# The linking integral of a cone and a curve in `ℝ⁴` does not change under deformations: `continuousOn_cb`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance`.

Archimedean step: T2 `continuousOn_cb`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

variable {a b : ℝ} (x y : ℝ → E4) (p : E4) (A B D : Coef)

variable {x y p A B D} (hx : Closed4 a x) (hy : Closed4 b y) (hA : ∀ σ, A.f σ 0 = 0) (hB : ∀ σ, B.f σ 1 = 0)
  (h0 : ∀ σ ∈ Icc (0 : ℝ) 1, ∀ ρ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, comb x y p A.f B.f D.f σ ρ s t ≠ 0)

include hx hy in
lemma continuousOn_cb {f g h : ℝ → ℝ → ℝ} (hf : Continuous fun q : ℝ × ℝ => f q.1 q.2)
    (hg : Continuous fun q : ℝ × ℝ => g q.1 q.2) (hh : Continuous fun q : ℝ × ℝ => h q.1 q.2) :
    ContinuousOn (cb x y p f g h) (box a b ×ˢ univ) :=
  continuousOn_comb hf hg hh (by fun_prop) (by fun_prop) (hx.cont.comp (by fun_prop) fun _ hm => hm.1.2.2.1)
    (hy.cont.comp (by fun_prop) fun _ hm => hm.1.2.2.2)

end QOU.FluidDynamics.S3
