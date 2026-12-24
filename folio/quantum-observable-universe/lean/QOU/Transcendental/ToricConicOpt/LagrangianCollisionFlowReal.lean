/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ToricConicOpt.LagrangianCollisionFlow
import Mathlib.Data.Real.Basic
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Topology.Instances.Matrix

/-!
# Topological Cell Openness for Lagrangian Collision Flow (`ℝ` Companion)

Archimedean topological companion to `ToricConicOpt.LagrangianCollisionFlow`, proving that strict
dominance cells `cell c x i` are open in `Fin m → ℝ` and that the selected active word is locally
constant on each cell (`epic qou-dk7p`).

Archimedean step: T3 `continuous_lagr`. The remaining 2 statement(s) of this file are one per module in the `LagrangianCollisionFlowReal/` chain; import `QOU.Transcendental.ToricConicOpt.LagrangianCollisionFlowReal.SelectedLocallyConstant` for all of them.

-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.Optimization.LagrangianCollisionFlow

variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}

omit [Fintype ι] [Nonempty ι] in
theorem continuous_lagr (c : ι → ℝ) (x : ι → Fin m → ℝ) (j : ι) :
    Continuous (fun ν : Fin m → ℝ => c j - ν ⬝ᵥ x j) :=
  continuous_const.sub (continuous_id.dotProduct continuous_const)


end QOU.Optimization.LagrangianCollisionFlow
