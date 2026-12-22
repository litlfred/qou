import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.AbcBeltrami
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DSinAdd

/-!
# `BeltramiSteadyEuler`, step 30 of 37: `abc_div`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abc_div
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)

theorem abc_div : ∀ x y z, (abc A B C).div x y z = 0 := by
  intro x y z; simp [VField.div, abc, px_abc₁, py_abc₂, pz_abc₃]
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
