/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.WatsonFCC.NormSqSub

/-!
# `weighted_two`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `weighted_two`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

/-- Completing the square for two weighted squared distances, to `1` and to `0`. -/
theorem weighted_two {u t : ℝ} (h : 0 < u + t) (z : ℂ) :
    u * ‖z - 1‖ ^ 2 + t * ‖z‖ ^ 2
      = (u + t) * ‖z - ⟨u / (u + t), 0⟩‖ ^ 2 + u * t / (u + t) := by
  have := norm_sq_sub z 0
  rw [sub_zero] at this
  rw [this]
  simp only [norm_sq_sub, Complex.one_re, Complex.one_im, Complex.zero_re, Complex.zero_im]
  field_simp
  ring

end MathlibExt.WatsonFCC
