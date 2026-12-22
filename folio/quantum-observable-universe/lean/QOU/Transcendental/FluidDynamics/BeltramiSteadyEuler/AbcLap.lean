import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.AbcDiv
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DerivHalfSqSum
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DSinAdd

/-!
# `BeltramiSteadyEuler`, step 31 of 37: `abc_lap`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abc_lap
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)

theorem abc_lap : ∀ x y z,
    lap (abc A B C).u₁ x y z = -1 * (abc A B C).u₁ x y z ∧
    lap (abc A B C).u₂ x y z = -1 * (abc A B C).u₂ x y z ∧
    lap (abc A B C).u₃ x y z = -1 * (abc A B C).u₃ x y z := by
  intro x y z
  refine ⟨?_, ?_, ?_⟩
  · simp only [lap, abc, px_abc₁, py_abc₁, pz_abc₁]
    simp only [px, py, pz, deriv_const', d_neg_sin, d_cos, abc₁]; ring
  · simp only [lap, abc, px_abc₂, py_abc₂, pz_abc₂]
    simp only [px, py, pz, deriv_const', d_neg_sin, d_cos, abc₂]; ring
  · simp only [lap, abc, px_abc₃, py_abc₃, pz_abc₃]
    simp only [px, py, pz, deriv_const', d_neg_sin, d_cos, d_sin, abc₃]; ring
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
