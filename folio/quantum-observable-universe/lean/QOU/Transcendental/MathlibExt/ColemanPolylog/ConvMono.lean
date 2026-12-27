/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# Smaller radius

Archimedean step: T3 `Conv.mono`

The condition only concerns radii below `r`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]

/-- Coefficients bounded for radius `r` are bounded for every smaller radius. -/
theorem Conv.mono {r r' : ℝ} {c : ℕ → K} (h : Conv r c) (hr : r' ≤ r) : Conv r' c :=
  fun s h0 hs => h s h0 (hs.trans_le hr)

end MathlibExt.ColemanPolylog
