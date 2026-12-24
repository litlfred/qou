/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.WatsonFCC.CubeFactor
import QOU.Transcendental.MathlibExt.WatsonFCC.NormSqSub

/-!
# `weighted_cube_roots`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `weighted_cube_roots`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open Real

/-- Completing the square for three weighted squared distances to the cube roots of unity. -/
theorem weighted_cube_roots {s t u : ℝ} (h : 0 < s ^ 2 + t ^ 2 + u ^ 2) (z : ℂ) :
    s ^ 2 * ‖z - 1‖ ^ 2 + (t ^ 2 * ‖z - rootPlus‖ ^ 2 + u ^ 2 * ‖z - rootMinus‖ ^ 2)
      = (s ^ 2 + t ^ 2 + u ^ 2)
          * ‖z - ⟨(s ^ 2 - (t ^ 2 + u ^ 2) / 2) / (s ^ 2 + t ^ 2 + u ^ 2),
              √3 / 2 * (t ^ 2 - u ^ 2) / (s ^ 2 + t ^ 2 + u ^ 2)⟩‖ ^ 2
        + 3 * (s ^ 2 * t ^ 2 + t ^ 2 * u ^ 2 + u ^ 2 * s ^ 2) / (s ^ 2 + t ^ 2 + u ^ 2) := by
  have h3 : √3 ^ 2 = 3 := sq_sqrt (by norm_num)
  simp only [norm_sq_sub, rootPlus, rootMinus, Complex.one_re, Complex.one_im]
  field_simp
  ring_nf
  simp only [h3]
  ring

end MathlibExt.WatsonFCC
