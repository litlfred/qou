import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic
import QOU.Core.BeltramiSteadyEuler

/-!
# `BeltramiSteadyEuler`, step 1 of 37: `deriv_half_sq_sum`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 deriv_half_sq_sum
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler

open Real

noncomputable section

/-! ## Part A — flat calculus in coordinates -/

/-- A scalar field on ℝ³ in coordinates `(x, y, z)`. -/
abbrev SField := ℝ → ℝ → ℝ → ℝ

/-- `∂/∂x` as the derivative of the `x`-slice. -/
noncomputable def px (f : SField) : SField := fun x y z => deriv (fun a => f a y z) x
/-- `∂/∂y`. -/
noncomputable def py (f : SField) : SField := fun x y z => deriv (fun b => f x b z) y
/-- `∂/∂z`. -/
noncomputable def pz (f : SField) : SField := fun x y z => deriv (fun c => f x y c) z

/-- A vector field on ℝ³, as three component functions. -/
structure VField where
  u₁ : SField
  u₂ : SField
  u₃ : SField

namespace VField

variable (u : VField)

noncomputable def curl₁ : SField := fun x y z => py u.u₃ x y z - pz u.u₂ x y z
noncomputable def curl₂ : SField := fun x y z => pz u.u₁ x y z - px u.u₃ x y z
noncomputable def curl₃ : SField := fun x y z => px u.u₂ x y z - py u.u₁ x y z

noncomputable def div : SField := fun x y z => px u.u₁ x y z + py u.u₂ x y z + pz u.u₃ x y z

/-- Kinetic-energy density `|u|²/2`. -/
noncomputable def ke : SField := fun x y z => (u.u₁ x y z ^ 2 + u.u₂ x y z ^ 2 + u.u₃ x y z ^ 2) / 2

/-- Advective derivative `(u·∇) f`. -/
noncomputable def adv (f : SField) : SField := fun x y z =>
  u.u₁ x y z * px f x y z + u.u₂ x y z * py f x y z + u.u₃ x y z * pz f x y z

/-- `curl u = λ u` everywhere. -/
def IsBeltrami (lam : ℝ) : Prop :=
  ∀ x y z, u.curl₁ x y z = lam * u.u₁ x y z ∧ u.curl₂ x y z = lam * u.u₂ x y z ∧
    u.curl₃ x y z = lam * u.u₃ x y z

/-- Every component has differentiable coordinate slices at every point. -/
def SlicesDiff : Prop :=
  ∀ f ∈ [u.u₁, u.u₂, u.u₃], ∀ x y z : ℝ,
    DifferentiableAt ℝ (fun a => f a y z) x ∧ DifferentiableAt ℝ (fun b => f x b z) y ∧
      DifferentiableAt ℝ (fun c => f x y c) z

end VField

/-- Flat Laplacian, diagonal second partials. -/
noncomputable def lap (f : SField) : SField := fun x y z =>
  px (px f) x y z + py (py f) x y z + pz (pz f) x y z

/-- Derivative of a sum of three squares, halved. -/
theorem deriv_half_sq_sum (f g h : ℝ → ℝ) (t : ℝ) (hf : DifferentiableAt ℝ f t)
    (hg : DifferentiableAt ℝ g t) (hh : DifferentiableAt ℝ h t) :
    deriv (fun a => (f a ^ 2 + g a ^ 2 + h a ^ 2) / 2) t =
      f t * deriv f t + g t * deriv g t + h t * deriv h t := by
  have H := (((hf.hasDerivAt.pow 2).add (hg.hasDerivAt.pow 2)).add
    (hh.hasDerivAt.pow 2)).div_const 2
  rw [show (fun a => (f a ^ 2 + g a ^ 2 + h a ^ 2) / 2) =
      (fun x => (f ^ 2 + g ^ 2 + h ^ 2) x / 2) from rfl, H.deriv]
  push_cast
  ring
end
end QOU.FluidDynamics.BeltramiSteadyEuler
