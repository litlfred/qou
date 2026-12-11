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
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.Optimization.LagrangianCollisionFlow

open Matrix

variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}

omit [Fintype ι] [Nonempty ι] in
theorem continuous_lagr (c : ι → ℝ) (x : ι → Fin m → ℝ) (j : ι) :
    Continuous (fun ν : Fin m → ℝ => c j - ν ⬝ᵥ x j) :=
  continuous_const.sub (continuous_id.dotProduct continuous_const)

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

/-- **The selected word is locally constant**: around any point of a cell there
is a neighbourhood on which the same word is active. -/
theorem selected_locally_constant {c : ι → ℝ} {x : ι → Fin m → ℝ} {i : ι}
    {μ : Fin m → ℝ} (h : μ ∈ cell c x i) :
    ∀ᶠ ν in nhds μ, Active c x ν i :=
  Filter.mem_of_superset ((isOpen_cell c x i).mem_nhds h)
    (fun _ hν => active_of_mem_cell hν)

end QOU.Optimization.LagrangianCollisionFlow
