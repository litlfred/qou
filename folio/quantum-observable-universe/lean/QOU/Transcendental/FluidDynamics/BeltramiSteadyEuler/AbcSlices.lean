import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.AbcLap
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DSinAdd

/-!
# `BeltramiSteadyEuler`, step 32 of 37: `abc_slices`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abc_slices
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)

theorem abc_slices : (abc A B C).SlicesDiff := by
  intro f hf x y z
  simp only [abc, List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at hf
  rcases hf with rfl | rfl | rfl <;> simp only [abc₁, abc₂, abc₃] <;>
    refine ⟨?_, ?_, ?_⟩ <;> fun_prop
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
