/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan

/-!
# `cos_two_arctan`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `cos_two_arctan`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open Real

/-- The cosine in the half-angle variable. -/
theorem cos_two_arctan (t : ℝ) : cos (2 * arctan t) = (1 - t ^ 2) / (1 + t ^ 2) := by
  have h : 0 < 1 + t ^ 2 := by positivity
  rw [cos_two_mul, cos_sq_arctan]
  field_simp
  ring

end MathlibExt.WatsonFCC
