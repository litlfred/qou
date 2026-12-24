import QOU.Transcendental.ToricConicOpt.LagrangianCollisionFlowReal.IsOpenCell
import ToricConicOpt.LagrangianCollisionFlow
import Mathlib.Data.Real.Basic
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Topology.Instances.Matrix

/-!
# `LagrangianCollisionFlowReal`, step 3 of 3: `selected_locally_constant`

Split from `QOU.Transcendental.ToricConicOpt.LagrangianCollisionFlowReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 selected_locally_constant
-/

set_option autoImplicit false
set_option linter.dupNamespace false


namespace QOU.Optimization.LagrangianCollisionFlow

variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}


/-- **The selected word is locally constant**: around any point of a cell there
is a neighbourhood on which the same word is active. -/
theorem selected_locally_constant {c : ι → ℝ} {x : ι → Fin m → ℝ} {i : ι}
    {μ : Fin m → ℝ} (h : μ ∈ cell c x i) :
    ∀ᶠ ν in nhds μ, Active c x ν i :=
  Filter.mem_of_superset ((isOpen_cell c x i).mem_nhds h)
    (fun _ hν => active_of_mem_cell hν)


end QOU.Optimization.LagrangianCollisionFlow
