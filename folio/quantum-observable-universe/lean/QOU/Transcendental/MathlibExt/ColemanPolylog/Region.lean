/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsIsColemanPolylog

/-!
# The four regions

Archimedean step: T3 `region`

If `‖z‖ = 1`, then `‖1 - z‖ ≤ 1`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- Every `z` satisfies `‖z‖ < 1`, or `‖z‖ > 1`, or `‖z‖ = 1` and `‖1 - z‖ < 1`, or `‖z‖ = ‖1 - z‖ =
1`. -/
theorem region (z : K) : ‖z‖ < 1 ∨ 1 < ‖z‖ ∨ (‖z‖ = 1 ∧ ‖1 - z‖ < 1) ∨ ‖z‖ = 1 ∧ ‖1 - z‖ = 1 := by
  rcases lt_trichotomy ‖z‖ 1 with h | h | h
  · exact Or.inl h
  · refine Or.inr (Or.inr ?_)
    have : ‖1 - z‖ ≤ 1 := by
      rw [sub_eq_add_neg]
      exact (IsUltrametricDist.norm_add_le_max _ _).trans (max_le (by simp) (by simp [h]))
    rcases this.lt_or_eq with h' | h'
    · exact Or.inl ⟨h, h'⟩
    · exact Or.inr ⟨h, h'⟩
  · exact Or.inr (Or.inl h)

end MathlibExt.ColemanPolylog
