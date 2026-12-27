/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsIsColemanPolylog

/-!
# Ultrametric fields are nonarchimedean rings

This makes the results of Mathlib on sums in nonarchimedean rings available.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

/-- An ultrametric normed field is a nonarchimedean ring. -/
scoped instance nonarchimedeanRing_of_isUltrametricDist : NonarchimedeanRing K where
  is_nonarchimedean := NonarchimedeanAddGroup.is_nonarchimedean

end MathlibExt.ColemanPolylog
