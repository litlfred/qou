import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivExpDecay

/-!
# `BeltramiSteadyEuler`, step 15 of 37: `d_sin_add`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 d_sin_add
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section

/-! ## Part B — the ABC flow -/

section ABC

variable (A B C : ℝ)

def abc₁ : SField := fun _ y z => A * sin z + C * cos y
def abc₂ : SField := fun x _ z => B * sin x + A * cos z
def abc₃ : SField := fun x y _ => C * sin y + B * cos x

/-- The Arnold–Beltrami–Childress field. -/
def abc : VField := ⟨abc₁ A C, abc₂ A B, abc₃ B C⟩

theorem d_sin_add (a k t : ℝ) : deriv (fun s => a * sin s + k) t = a * cos t :=
  (((hasDerivAt_sin t).const_mul a).add_const k).deriv
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
