import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.BeltramiEigenNs
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler.DSinAdd

/-!
# `BeltramiSteadyEuler`, step 37 of 37: `abc_ns_exact`

Split from `QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abc_ns_exact
-/

namespace QOU.FluidDynamics.BeltramiSteadyEuler
open Real
noncomputable section
section ABC
variable (A B C : ℝ)

/-- **ABC is an exact global NS solution.** For every `ν, A, B, C`,
`U(t) = e^{−νt} u_ABC` with `P(t) = −e^{−2νt}|u_ABC|²/2` solves incompressible
Navier–Stokes at every `(t, x, y, z) ∈ ℝ⁴`. -/
theorem abc_ns_exact (ν : ℝ) :
    IsNS ν (fun t => (abc A B C).smul (Real.exp (-(ν * 1) * t)))
      (fun t a b c => Real.exp (-(ν * 1) * t) ^ 2 * (-(abc A B C).ke a b c)) :=
  beltrami_eigen_ns (abc A B C) (abc_slices A B C) (abc_beltrami A B C) (abc_div A B C)
    (abc_lap A B C)
end ABC
end
end QOU.FluidDynamics.BeltramiSteadyEuler
