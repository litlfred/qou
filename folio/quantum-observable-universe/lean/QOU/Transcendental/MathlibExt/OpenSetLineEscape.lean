/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Algebra.GroupWithZero
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Small steps out of a point do not leave an open set

Archimedean step: T3 `exists_forall_step_mem_of_isOpen`

A small translation of a point, combined with a small rescaling, stays inside an open set. This is
the one topological input of Ehrhart's theorem and of Ehrhart–Macdonald reciprocity.
-/

set_option autoImplicit false

namespace MathlibExt.OpenSetLineEscape

theorem exists_forall_step_mem_of_isOpen {E : Type*} [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] {U : Set E}
    (hU : IsOpen U) {x : E} (hx : x ∈ U) (w : E) (r : ℝ) :
    ∃ N : ℕ, ∀ m ≥ N, (1 - 1 / ((m : ℝ) + 1) * r)⁻¹ • (x - (1 / ((m : ℝ) + 1)) • w) ∈ U := by
  have h0 := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
  have h1 : Filter.Tendsto (fun m : ℕ => (1 - 1 / ((m : ℝ) + 1) * r)⁻¹ •
      (x - (1 / ((m : ℝ) + 1)) • w)) Filter.atTop (nhds ((1 - 0 * r)⁻¹ • (x - (0 : ℝ) • w))) :=
    ((tendsto_const_nhds.sub (h0.mul_const r)).inv₀ (by simp)).smul
      (tendsto_const_nhds.sub (h0.smul_const w))
  have h2 : (1 - 0 * r)⁻¹ • (x - (0 : ℝ) • w) = x := by simp
  rw [h2] at h1
  exact Filter.eventually_atTop.1 (h1.eventually (hU.mem_nhds hx))

end MathlibExt.OpenSetLineEscape
