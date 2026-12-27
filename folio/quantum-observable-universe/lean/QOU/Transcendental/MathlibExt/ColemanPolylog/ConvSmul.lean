/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# Multiples of a coefficient sequence

Archimedean step: T3 `Conv.smul`

The norm is multiplicative.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

/-- Multiplication by a constant preserves convergence below `r`. -/
theorem Conv.smul {r : ℝ} {c : ℕ → K} (h : Conv r c) (a : K) : Conv r (fun j => a * c j) := by
  intro s h0 hs
  obtain ⟨C, hC⟩ := h s h0 hs
  refine ⟨‖a‖ * C, fun j => ?_⟩
  rw [norm_mul, mul_assoc]
  gcongr
  exact hC j

end MathlibExt.ColemanPolylog
