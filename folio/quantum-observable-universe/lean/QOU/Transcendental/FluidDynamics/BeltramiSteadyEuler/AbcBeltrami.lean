import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.PzAbc₃
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DSinAdd

/-!
# `BeltramiSteadyEuler`, step 29 of 37: `abc_beltrami`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abc_beltrami
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)

theorem abc_beltrami : (abc A B C).IsBeltrami 1 := by
  intro x y z
  simp only [VField.curl₁, VField.curl₂, VField.curl₃, abc, px_abc₂, px_abc₃, py_abc₁,
    py_abc₃, pz_abc₁, pz_abc₂, abc₁, abc₂, abc₃]
  refine ⟨?_, ?_, ?_⟩ <;> ring
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
