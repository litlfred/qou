import QOU.Transcendental.FluidDynamics.FiniteRankFlow.BkmCriterion
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.GlobalSolution
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.BlowupSolves
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.BlowupNotExtends

/-!
# The incompressible `q`-Navier–Stokes flow at finite rank

A Frobenius–Hopf aether is dualizable, so in a realisation by finite-dimensional spaces its
1-forms and 2-forms are finite-dimensional. On the space `E` of divergence-free 1-forms the
incompressible equation, with the pressure removed by projection, is

  `v' = β(D v, v) - ν L v`,

where `D v` is the vorticity, `β(ω, v)` the projected Lamb term `-ω ⌟ v` and `L ≥ 0` the
Laplacian. Here `β` is any bilinear map.

* `bkm_criterion`: a solution on `[0, T)` extends past `T` if and only if
  `∫₀ᵀ |D v| dt < ∞`. Nothing is assumed about `β`, so blow-up is possible
  (`blowup_solves`, `blowup_not_extends`: for `β(ω, v) = ω v` on the line, `v = 1/(1-t)`).
* `global_solution`: if the Lamb term does no work, `⟪β(ω, v), v⟫ = 0`, then every start
  has exactly one solution for all time. It is smooth and its energy never exceeds the
  initial energy, so by `bkm_criterion` its vorticity integral is finite on every interval.

Not covered: the compressible system with variable density and quantum potential, and any
infinite-dimensional realisation. The constants depend on the rank.
-/
