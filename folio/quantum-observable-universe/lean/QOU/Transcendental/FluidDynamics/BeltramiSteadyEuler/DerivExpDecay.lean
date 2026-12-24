import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PzConstMul
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum

/-!
# `BeltramiSteadyEuler`, step 14 of 37: `deriv_exp_decay`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 deriv_exp_decay
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section

/-- Navier–Stokes residuals of a time-dependent field `U` with pressure `P`:
`∂ₜUᵢ + (U·∇)Uᵢ + ∂ᵢP − ν ΔUᵢ`. -/
noncomputable def nsRes₁ (ν : ℝ) (U : ℝ → VField) (P : ℝ → SField) (t x y z : ℝ) : ℝ :=
  deriv (fun s => (U s).u₁ x y z) t + (U t).adv (U t).u₁ x y z + px (P t) x y z -
    ν * lap (U t).u₁ x y z
noncomputable def nsRes₂ (ν : ℝ) (U : ℝ → VField) (P : ℝ → SField) (t x y z : ℝ) : ℝ :=
  deriv (fun s => (U s).u₂ x y z) t + (U t).adv (U t).u₂ x y z + py (P t) x y z -
    ν * lap (U t).u₂ x y z
noncomputable def nsRes₃ (ν : ℝ) (U : ℝ → VField) (P : ℝ → SField) (t x y z : ℝ) : ℝ :=
  deriv (fun s => (U s).u₃ x y z) t + (U t).adv (U t).u₃ x y z + pz (P t) x y z -
    ν * lap (U t).u₃ x y z

/-- `U` with pressure `P` is an exact incompressible NS solution on ℝ⁴ = ℝₜ × ℝ³. -/
def IsNS (ν : ℝ) (U : ℝ → VField) (P : ℝ → SField) : Prop :=
  ∀ t x y z, (U t).div x y z = 0 ∧ nsRes₁ ν U P t x y z = 0 ∧
    nsRes₂ ν U P t x y z = 0 ∧ nsRes₃ ν U P t x y z = 0

theorem deriv_exp_decay (k a t : ℝ) :
    deriv (fun s => Real.exp (-k * s) * a) t = -k * (Real.exp (-k * t) * a) := by
  have H := (((hasDerivAt_id t).const_mul (-k)).exp).mul_const a
  rw [show (fun s => Real.exp (-k * s) * a) = fun s => Real.exp (-k * id s) * a from rfl,
    H.deriv]
  simp only [id]; ring
end
end QOU.FluidDynamics.BeltramiSteadyEuler
