import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesMono
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.ContDiffQNS
import Mathlib.Analysis.Normed.Operator.Mul
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Tactic.FieldSimp

/-!
# A finite-rank flow that blows up: the solution `1/(1-t)`
-/

open Set

namespace QOU.FluidDynamics.FiniteRankFlow

/-- The scalar model `v' = v²`, which is `qNS` with `β(ω, v) = ω v`, `D = id`, `L = 0`. -/
noncomputable def scalarModel : ℝ → ℝ :=
  qNS (ContinuousLinearMap.mul ℝ ℝ) (ContinuousLinearMap.id ℝ ℝ) 0 0

/-- `1/(1-t)` solves the scalar model on `[0, 1)`. -/
theorem blowup_solves : Solves scalarModel (fun t => (1 - t)⁻¹) (Ico 0 1) := by
  intro t ht
  have h1 : (1 : ℝ) - t ≠ 0 := by linarith [ht.2]
  have := (((hasDerivAt_id t).const_sub 1).inv h1).hasDerivWithinAt (s := Ico 0 1)
  convert this using 1
  · first | rfl | (funext x; simp)
  simp [scalarModel, qNS]
  field_simp

end QOU.FluidDynamics.FiniteRankFlow
