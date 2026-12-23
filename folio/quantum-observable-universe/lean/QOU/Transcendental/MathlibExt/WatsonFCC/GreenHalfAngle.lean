/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.WatsonFCC.CosTwoArctan

/-!
# `green_half_angle`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `green_half_angle`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open Real

/-- In the half-angle variables the lattice Green function with its Jacobian is `6 / e₂`, where
`e₂ = a² + b² + c² + a²b² + b²c² + c²a²`. -/
theorem green_half_angle (a b c : ℝ) :
    2 / (1 + a ^ 2) * (2 / (1 + b ^ 2) * (2 / (1 + c ^ 2) *
      (1 / (1 - (cos (2 * arctan a) * cos (2 * arctan b) + cos (2 * arctan b) * cos (2 * arctan c)
        + cos (2 * arctan a) * cos (2 * arctan c)) / 3))))
      = 6 * (1 / ((a ^ 2 + b ^ 2 + a ^ 2 * b ^ 2) + (1 + a ^ 2 + b ^ 2) * c ^ 2)) := by
  have ha : 0 < 1 + a ^ 2 := by positivity
  have hb : 0 < 1 + b ^ 2 := by positivity
  have hc : 0 < 1 + c ^ 2 := by positivity
  have e : 1 - (cos (2 * arctan a) * cos (2 * arctan b) + cos (2 * arctan b) * cos (2 * arctan c)
        + cos (2 * arctan a) * cos (2 * arctan c)) / 3
      = 4 * ((a ^ 2 + b ^ 2 + a ^ 2 * b ^ 2) + (1 + a ^ 2 + b ^ 2) * c ^ 2)
        / (3 * ((1 + a ^ 2) * (1 + b ^ 2) * (1 + c ^ 2))) := by
    simp only [cos_two_arctan]
    field_simp
    ring
  rw [e, one_div_div]
  rcases eq_or_ne ((a ^ 2 + b ^ 2 + a ^ 2 * b ^ 2) + (1 + a ^ 2 + b ^ 2) * c ^ 2) 0 with h | h
  · rw [h]; simp
  · field_simp
    ring

end MathlibExt.WatsonFCC
