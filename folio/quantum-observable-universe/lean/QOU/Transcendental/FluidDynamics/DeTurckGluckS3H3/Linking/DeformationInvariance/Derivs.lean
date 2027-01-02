import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance.Defs

/-!
# The linking integral of a cone and a curve in `ℝ⁴` does not change under deformations: `derivs`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance`.

Archimedean step: T2 `derivs`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

variable {a b : ℝ} (x y : ℝ → E4) (p : E4) (A B D : Coef)

variable {x y p A B D} (hx : Closed4 a x) (hy : Closed4 b y) (hA : ∀ σ, A.f σ 0 = 0) (hB : ∀ σ, B.f σ 1 = 0)
  (h0 : ∀ σ ∈ Icc (0 : ℝ) 1, ∀ ρ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, comb x y p A.f B.f D.f σ ρ s t ≠ 0)

/-- The four derivatives, at the parameters `q`. -/
lemma derivs {q : ℝ × ℝ × ℝ × ℝ} (h : comb x y p A.f B.f D.f q.1 q.2.1 q.2.2.1 q.2.2.2 ≠ 0) :
    d1 x y p A B D (par x y q) - d2 x y p A B D (par x y q) + d3 x y p A B D (par x y q) - d4 x y p A B D (par x y q) = 0 :=
  dang_closed h _ _ _ _ _ _ _ _ _ 0

end QOU.FluidDynamics.S3
