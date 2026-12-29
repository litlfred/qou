import QOU.Transcendental.MathlibExt.BringSchottkyZeros.SquareRoots.ProdPLine

/-!
# Bounds for `θ₃` on the line: `ser3_box`

One step towards `no_holomorphic_root`: no holomorphic function gives the Schottky relation with
square roots on Bring's half-plane; see `SquareRoots/NoHolomorphicRoot.lean`.

Archimedean step: T2 `ser3_box`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology MathlibExt.SingularModuli
open scoped Real ComplexConjugate

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem ser3_box {x e : ℝ} (h0 : 0 ≤ x) (h1 : x < 1) (he : 2 * (x ^ 16 / (1 - x)) ≤ e) :
    |(ser3 (I * (x : ℝ))).re - (1 + 2 * x ^ 4)| ≤ e ∧
      |(ser3 (I * (x : ℝ))).im - (2 * x + 2 * x ^ 9)| ≤ e := by
  have h := serX_tail (z := I * (x : ℝ)) (r := x) (by simp [abs_of_nonneg h0]) h1
  have e1 : ser3 (I * (x : ℝ)) - ((1 + 2 * x ^ 4 : ℝ) + (2 * x + 2 * x ^ 9 : ℝ) * I) =
      2 * (serX (I * (x : ℝ)) - (I * x + (I * x) ^ 4 + (I * x) ^ 9)) := by
    rw [ser3, mul_pow, mul_pow, I_pow_four, show I ^ 9 = I by
      rw [show 9 = 4 + 4 + 1 by rfl, pow_add, pow_add, I_pow_four]; ring]
    push_cast; ring
  have e2 : ‖ser3 (I * (x : ℝ)) - ((1 + 2 * x ^ 4 : ℝ) + (2 * x + 2 * x ^ 9 : ℝ) * I)‖ ≤ e := by
    rw [e1, norm_mul]
    refine le_trans ?_ he
    simpa using h
  constructor
  · have := (abs_re_le_norm _).trans e2
    simpa only [sub_re, add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero] using this
  · have := (abs_im_le_norm _).trans e2
    simpa only [sub_im, add_im, ofReal_im, im_ofReal_mul, I_im, mul_one, zero_add] using this

end

end MathlibExt.BringSchottkyZeros
