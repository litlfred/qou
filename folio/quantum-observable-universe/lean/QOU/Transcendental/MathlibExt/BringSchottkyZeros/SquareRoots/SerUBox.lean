import QOU.Transcendental.MathlibExt.BringSchottkyZeros.SquareRoots.SerThreeBox

/-!
# A bound for `θ₂` on the line: `serU_box`

One step towards `no_holomorphic_root`: no holomorphic function gives the Schottky relation with
square roots on Bring's half-plane; see `SquareRoots/NoHolomorphicRoot.lean`.

Archimedean step: T2 `serU_box`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology MathlibExt.SingularModuli
open scoped Real ComplexConjugate

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem serU_box {x : ℝ} (h0 : 0 ≤ x) (h1 : x < 1) :
    1 - x ^ 2 - x ^ 6 - x ^ 12 / (1 - x) ≤ (serU (I * (x : ℝ))).re := by
  have h := serU_tail (z := I * (x : ℝ)) (r := x) (by simp [abs_of_nonneg h0]) h1
  have e1 : (1 + (I * (x : ℂ)) ^ 2 + (I * x) ^ 6) = ((1 - x ^ 2 - x ^ 6 : ℝ) : ℂ) := by
    push_cast
    rw [mul_pow, mul_pow, show I ^ 6 = I ^ 4 * I ^ 2 by ring, I_pow_four, I_sq]; ring
  rw [e1] at h
  have := (abs_re_le_norm _).trans h
  rw [sub_re, ofReal_re] at this
  linarith [(abs_le.1 this).1]

end

end MathlibExt.BringSchottkyZeros
