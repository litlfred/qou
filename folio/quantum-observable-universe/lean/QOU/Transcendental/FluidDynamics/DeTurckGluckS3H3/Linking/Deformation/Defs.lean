import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm
import QOU.Transcendental.MathlibExt.GaussLinking.CurveDeformation

/-!
# The linking integral of a cone and a curve in `ℝ⁴` under deformations: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

/-- A closed curve in `ℝ⁴`, differentiable outside a countable set, with bounded derivative. -/
structure Closed4 (a : ℝ) (x : ℝ → E4) : Prop where
  nonneg : 0 ≤ a
  cont : ContinuousOn x (Icc 0 a)
  closed : x a = x 0
  ex : ∃ C : Set ℝ, C.Countable ∧ ∃ B : ℝ, ∀ t ∈ Ioo 0 a \ C, DifferentiableAt ℝ x t ∧ ‖deriv x t‖ ≤ B

/-- A function of `(σ, ρ)` with its first derivatives and its mixed second derivative. -/
structure Coef where
  f : ℝ → ℝ → ℝ
  f₁ : ℝ → ℝ → ℝ
  f₂ : ℝ → ℝ → ℝ
  f₁₂ : ℝ → ℝ → ℝ
  cf : Continuous fun q : ℝ × ℝ => f q.1 q.2
  cf₁ : Continuous fun q : ℝ × ℝ => f₁ q.1 q.2
  cf₂ : Continuous fun q : ℝ × ℝ => f₂ q.1 q.2
  cf₁₂ : Continuous fun q : ℝ × ℝ => f₁₂ q.1 q.2
  d₁ : ∀ σ ρ, HasDerivAt (fun σ => f σ ρ) (f₁ σ ρ) σ
  d₂ : ∀ σ ρ, HasDerivAt (f σ) (f₂ σ ρ) ρ
  d₁₂ : ∀ σ ρ, HasDerivAt (f₁ σ) (f₁₂ σ ρ) ρ
  d₂₁ : ∀ σ ρ, HasDerivAt (fun σ => f₂ σ ρ) (f₁₂ σ ρ) σ

/-- `f x(s) - g y(t) + h p`. -/
noncomputable def comb (x y : ℝ → E4) (p : E4) (f g h : ℝ → ℝ → ℝ) (σ ρ s t : ℝ) : E4 := f σ ρ • x s - g σ ρ • y t + h σ ρ • p

/-- The angular form of the cone and the curve. -/
noncomputable def coneForm (x y : ℝ → E4) (p : E4) (A B D : Coef) (σ : ℝ) (q : ℝ × ℝ × ℝ) : ℝ :=
  ang (comb x y p A.f B.f D.f σ q.1 q.2.1 q.2.2) (comb x y p A.f₂ B.f₂ D.f₂ σ q.1 q.2.1 q.2.2) (A.f σ q.1 • deriv x q.2.1)
    ((-B.f σ q.1) • deriv y q.2.2)

/-- The measure on the parameters `(ρ, s, t)`. -/
noncomputable def coneMeas (a b : ℝ) : Measure (ℝ × ℝ × ℝ) :=
  (volume.restrict (Ioc 0 1)).prod ((volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)))

instance (a b : ℝ) : IsFiniteMeasure (coneMeas a b) := by unfold coneMeas; infer_instance

end QOU.FluidDynamics.S3
