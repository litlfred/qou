/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.CitedLatticeCountsReal

/-!
# `fccLambda_le_one`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `fccLambda_le_one`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- The structure function of the face-centred cubic lattice is at most one. -/
theorem fccLambda_le_one (k : Fin 3 → ℝ) : MathlibExt.CitedLattice.fccLambda k ≤ 1 := by
  unfold MathlibExt.CitedLattice.fccLambda
  nlinarith [sq_nonneg (cos (k 0) - cos (k 1)), sq_nonneg (cos (k 1) - cos (k 2)),
    sq_nonneg (cos (k 0) - cos (k 2)), cos_sq_le_one (k 0), cos_sq_le_one (k 1),
    cos_sq_le_one (k 2)]

end MathlibExt.WatsonFCC
