/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvDeriv
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvSummable
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtSeries

/-!
# The derivative of a rigid function is rigid

Archimedean step: T3 `Rig.exists_deriv`

Differentiate the series term by term.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
variable [CompleteSpace K]

/-- A rigid function has a derivative on its disc, and the derivative is rigid. -/
theorem Rig.exists_deriv {r : ℝ} {f : K → K} (h : Rig r f) :
    ∃ g, Rig r g ∧ ∀ x, ‖x‖ < r → HasDerivAt f (g x) x := by
  obtain ⟨c, hc, h⟩ := h
  exact ⟨fun x => ∑' j : ℕ, ((j + 1 : ℕ) : K) * c (j + 1) * x ^ j,
    ⟨_, hc.deriv, fun x hx => (hc.deriv.summable hx).hasSum⟩,
    fun x hx => hasDerivAt_series hc h hx (hc.deriv.summable hx).hasSum⟩

end MathlibExt.ColemanPolylog
