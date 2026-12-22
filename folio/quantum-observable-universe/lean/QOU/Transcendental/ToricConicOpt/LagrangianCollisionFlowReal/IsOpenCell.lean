import QOU.Transcendental.ToricConicOpt.LagrangianCollisionFlowReal
import ToricConicOpt.LagrangianCollisionFlow
import Mathlib.Data.Real.Basic
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Topology.Instances.Matrix

/-!
# `LagrangianCollisionFlowReal`, step 2 of 3: `isOpen_cell`

Split from `QOU.Transcendental.ToricConicOpt.LagrangianCollisionFlowReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isOpen_cell
-/

set_option autoImplicit false
set_option linter.dupNamespace false


namespace QOU.Optimization.LagrangianCollisionFlow

variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}


omit [Nonempty ι] in
/-- **Cells are open.** -/
theorem isOpen_cell (c : ι → ℝ) (x : ι → Fin m → ℝ) (i : ι) : IsOpen (cell c x i) := by
  have : cell c x i = ⋂ j, {ν | j ≠ i → c i - ν ⬝ᵥ x i < c j - ν ⬝ᵥ x j} := by
    ext ν; simp [cell]
  rw [this]
  refine isOpen_iInter_of_finite (fun j => ?_)
  by_cases hji : j = i
  · simp [hji]
  · simpa [hji] using isOpen_lt (continuous_lagr c x i) (continuous_lagr c x j)


end QOU.Optimization.LagrangianCollisionFlow
