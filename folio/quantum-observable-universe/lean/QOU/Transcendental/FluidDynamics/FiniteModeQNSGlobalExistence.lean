import QOU.Transcendental.FluidDynamics.FiniteModeQNSGlobalExistence.EnergyLe
import QOU.Transcendental.FluidDynamics.FiniteModeQNSGlobalExistence.GlobalExistence
import QOU.Transcendental.FluidDynamics.FiniteModeQNSGlobalExistence.Rotation
import QOU.Transcendental.FluidDynamics.FiniteModeQNSGlobalExistence.Unique

/-!
# Finite-mode `q`-Navier–Stokes: energy inequality, uniqueness and global existence

This module is about the **finite-mode** (Galerkin-truncated) system only. It is not the
conjecture `conj:q-ns-wellposedness`, which concerns the full categorical system and
stays open.

On a finite-dimensional real inner product space `E` consider

  `ẋ = -ν Λ x + B(x, x)`,

with `ν ≥ 0`, `Λ` positive semidefinite (`⟪Λ x, x⟫ ≥ 0`) and `B` bilinear with
`⟪B(x, x), x⟫ = 0` for every `x` (`Hypotheses`): the advection term does no work, which
is what the `q`-advection term keeps after Galerkin truncation. Self-adjointness of `Λ`
is not used. Then `d/dt ‖x‖² = -2ν⟪Λ x, x⟫ ≤ 0` (`inner_field_nonpos`), and:

* `finiteMode_energy_le`: every solution on `[0, T]` satisfies `‖x t‖ ≤ ‖x 0‖`;
* `finiteMode_unique`: two solutions on `[0, T]` with the same start agree;
* `finiteMode_global_existence`: every start has exactly one solution on `[0, ∞)`, and
  its norm never exceeds the initial one.

The field is polynomial, hence `C¹` (`contDiff_field`), and produces no energy, so the
last two follow from `QOU.FluidDynamics.FiniteRankFlow.global_wellposed` and
`Solves.unique` (a cut-off outside a large ball, Picard–Lindelöf on every interval, the
energy estimate keeping the solution in the ball). Compared with
`FiniteRankFlow.global_solution`, the hypothesis here is the weaker `⟪B(x, x), x⟫ = 0`
rather than `⟪β a x, x⟫ = 0` for all `a, x`.

Non-vacuity: `finiteModeHypotheses_rotation` gives the nonzero `B(x, y) = x₀ · (-y₁, y₀)`
on `ℝ²` with `Λ = id`, `ν = 1`.
-/
