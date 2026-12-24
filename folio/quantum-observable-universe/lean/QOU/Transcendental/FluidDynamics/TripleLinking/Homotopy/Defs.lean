import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.IntegralZeroFst
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.IntegralZeroSnd
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle

/-!
# The degree integral of a map of a torus is a homotopy invariant: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy`.

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- A closed curve, differentiable outside a countable set, with bounded derivative. -/
structure TorusLoop {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (a : ℝ) (x : ℝ → E) : Prop where
  nonneg : 0 ≤ a
  cont : ContinuousOn x (Icc 0 a)
  closed : x a = x 0
  ex : ∃ C : Set ℝ, C.Countable ∧ ∃ B : ℝ, ∀ t ∈ Ioo 0 a \ C, DifferentiableAt ℝ x t ∧ ‖deriv x t‖ ≤ B

/-- **The degree integral** of a map `G : [0, a] × [0, b] → ℝ³ ∖ {0}`: the integral of the solid angle form. -/
noncomputable def degInt (a b : ℝ) (G : ℝ → ℝ → E3) : ℝ :=
  ∫ p in Ioc 0 a ×ˢ Ioc 0 b, solidForm (G p.1 p.2) (deriv (fun s => G s p.2) p.1) (deriv (G p.1) p.2)

/-- The measure on the rectangle. -/
noncomputable def rectMeas (a b : ℝ) : Measure (ℝ × ℝ) := (volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b))

/-- The measure on the parameters `(τ, s, t)`. -/
noncomputable def cubeMeas (a b : ℝ) : Measure (ℝ × ℝ × ℝ) := (volume.restrict (Ioc 0 1)).prod (rectMeas a b)

noncomputable instance (a b : ℝ) : IsFiniteMeasure (rectMeas a b) := by unfold rectMeas; infer_instance

noncomputable instance (a b : ℝ) : IsFiniteMeasure (cubeMeas a b) := by unfold cubeMeas; infer_instance

end QOU.TripleLinking

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics.S3

namespace QOU.TripleLinking

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup E'] [NormedSpace ℝ E']

/-- The vector `(0, u, 0)`. -/
def inU (u : E) : ℝ × E × E' := (0, u, 0)

/-- The vector `(0, 0, v)`. -/
def inV (v : E') : ℝ × E × E' := (0, 0, v)

/-- The vector `(1, 0, 0)`. -/
def inT : ℝ × E × E' := (1, 0, 0)

end QOU.TripleLinking
