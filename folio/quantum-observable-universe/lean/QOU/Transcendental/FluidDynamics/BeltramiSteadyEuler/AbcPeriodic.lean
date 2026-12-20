import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.AbcSlices
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DSinAdd

/-!
# `BeltramiSteadyEuler`, step 33 of 37: `abc_periodic`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abc_periodic
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)

/-- The ABC field is `2π`-periodic in each variable, so it descends to `T³`. -/
theorem abc_periodic (x y z : ℝ) :
    (abc A B C).u₁ (x + 2 * π) y z = (abc A B C).u₁ x y z ∧
    (abc A B C).u₁ x (y + 2 * π) z = (abc A B C).u₁ x y z ∧
    (abc A B C).u₁ x y (z + 2 * π) = (abc A B C).u₁ x y z ∧
    (abc A B C).u₂ (x + 2 * π) y z = (abc A B C).u₂ x y z ∧
    (abc A B C).u₂ x (y + 2 * π) z = (abc A B C).u₂ x y z ∧
    (abc A B C).u₂ x y (z + 2 * π) = (abc A B C).u₂ x y z ∧
    (abc A B C).u₃ (x + 2 * π) y z = (abc A B C).u₃ x y z ∧
    (abc A B C).u₃ x (y + 2 * π) z = (abc A B C).u₃ x y z ∧
    (abc A B C).u₃ x y (z + 2 * π) = (abc A B C).u₃ x y z := by
  simp [abc, abc₁, abc₂, abc₃, sin_add_two_pi, cos_add_two_pi]
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
