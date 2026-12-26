import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.GramSign.SinMulSinLt

/-!
# The signs of the cofactors: `diag_neg`

A step of `GramSign.lean`.

Archimedean step: T3 diag_neg
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

/-- The sign of a cofactor on the diagonal. -/
theorem diag_neg {a b g : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hg : 0 ≤ g) (h : a + b + g < π) :
    1 - cos a ^ 2 - cos b ^ 2 - cos g ^ 2 - 2 * cos a * cos b * cos g < 0 := by
  have h1 := sin_mul_sin_lt ha hb hg h
  have h2 : 0 ≤ sin b * sin g :=
    mul_nonneg (sin_nonneg_of_nonneg_of_le_pi hb (by linarith))
      (sin_nonneg_of_nonneg_of_le_pi hg (by linarith))
  have h3 : (sin b * sin g) ^ 2 = (1 - cos b ^ 2) * (1 - cos g ^ 2) := by
    rw [mul_pow, sin_sq, sin_sq]
  nlinarith [mul_pos (sub_pos.2 h1) (add_pos_of_nonneg_of_pos h2 (h2.trans_lt h1))]

end QOU.HyperbolicVolume.TruncatedTetrahedron
