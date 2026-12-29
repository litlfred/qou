/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsIsColemanPolylog

/-!
# The ultrametric inequality for differences

Archimedean step: T3 `norm_sub_le_max_norm`

Apply the inequality for sums to `x + (-y)`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

/-- One has `‖x - y‖ ≤ max ‖x‖ ‖y‖`. -/
theorem norm_sub_le_max_norm {F : Type*} [NormedField F] [IsUltrametricDist F] (x y : F) :
    ‖x - y‖ ≤ max ‖x‖ ‖y‖ := by
  rw [sub_eq_add_neg, ← norm_neg y]; exact IsUltrametricDist.norm_add_le_max _ _

end MathlibExt.ColemanPolylog
