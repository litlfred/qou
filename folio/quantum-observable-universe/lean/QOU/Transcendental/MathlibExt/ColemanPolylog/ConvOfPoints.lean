/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# Convergence from summability at points

Archimedean step: T3 `conv_of_points`

The terms of a convergent series are bounded.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}
variable {F : Type*} [NontriviallyNormedField F]

/-- If for every `s < r` the series is summable at some `x` with `s ≤ ‖x‖`, its coefficients
converge below `r`. -/
theorem conv_of_points {r : ℝ} {c : ℕ → F}
    (h : ∀ s, 0 < s → s < r → ∃ x : F, s ≤ ‖x‖ ∧ Summable fun j => c j * x ^ j) : Conv r c := by
  intro s h0 hs
  obtain ⟨x, hx, hS⟩ := h s h0 hs
  obtain ⟨C, hC⟩ := hS.tendsto_atTop_zero.norm.bddAbove_range
  refine ⟨C, fun j => le_trans ?_ (hC ⟨j, rfl⟩)⟩
  show _ ≤ ‖c j * x ^ j‖
  rw [norm_mul, norm_pow]
  gcongr

end MathlibExt.ColemanPolylog
