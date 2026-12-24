import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.GramSign.NegSinMulSinLt
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.GramSign.SinMulSinLt

/-!
# The signs of the cofactors: `offdiag`

A step of `GramSign.lean`.

Archimedean step: T3 offdiag
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

/-- The sign of a cofactor outside the diagonal, and of a minor. -/
theorem offdiag {a b c d g e : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (hg : 0 ≤ g)
    (he : 0 ≤ e) (h1 : a + b + g < π) (h2 : c + d + g < π) (h3 : b + d + e < π) :
    0 < (cos a + cos g * cos b) * (cos c + cos g * cos d) +
      (1 - cos g ^ 2) * (cos b * cos d + cos e) ∧
    (g ≠ 0 → (1 - cos a ^ 2 - cos b ^ 2 - cos g ^ 2 - 2 * cos a * cos b * cos g) *
      (1 - cos c ^ 2 - cos d ^ 2 - cos g ^ 2 - 2 * cos c * cos d * cos g) <
        ((cos a + cos g * cos b) * (cos c + cos g * cos d) +
          (1 - cos g ^ 2) * (cos b * cos d + cos e)) ^ 2) := by
  have p1 := sin_mul_sin_lt ha hb hg h1
  have p2 := sin_mul_sin_lt hc hd hg h2
  have p3 := neg_sin_mul_sin_lt hb hd he h3
  have sg : 0 ≤ sin g := sin_nonneg_of_nonneg_of_le_pi hg (by linarith)
  have sb : 0 ≤ sin b := sin_nonneg_of_nonneg_of_le_pi hb (by linarith)
  have sd : 0 ≤ sin d := sin_nonneg_of_nonneg_of_le_pi hd (by linarith)
  have qg := sin_sq_add_cos_sq g
  have qb := sin_sq_add_cos_sq b
  have qd := sin_sq_add_cos_sq d
  set A := cos a + cos g * cos b with hA
  set B := cos c + cos g * cos d with hB
  have e1 : 1 - cos a ^ 2 - cos b ^ 2 - cos g ^ 2 - 2 * cos a * cos b * cos g =
      (sin b * sin g) ^ 2 - A ^ 2 := by
    rw [mul_pow, sin_sq, sin_sq, hA]; ring
  have e2 : 1 - cos c ^ 2 - cos d ^ 2 - cos g ^ 2 - 2 * cos c * cos d * cos g =
      (sin d * sin g) ^ 2 - B ^ 2 := by
    rw [mul_pow, sin_sq, sin_sq, hB]; ring
  have e3 : 1 - cos g ^ 2 = sin g ^ 2 := by rw [sin_sq]
  have hσ := mul_nonneg sb sg
  have hτ := mul_nonneg sd sg
  have h := minor_lt hσ hτ p1 p2 (c := sin g ^ 2 * (cos b * cos d + cos e))
  rw [e1, e2, e3]
  refine ⟨h.1 ?_, fun h0 => h.2 ?_⟩
  · have := mul_nonneg (sq_nonneg (sin g)) (by linarith : 0 ≤ cos b * cos d + cos e + sin b * sin d)
    linear_combination this
  · have sg' : 0 < sin g := sin_pos_of_pos_of_lt_pi (lt_of_le_of_ne hg h0.symm) (by linarith)
    have := mul_pos (pow_pos sg' 2) (by linarith : 0 < cos b * cos d + cos e + sin b * sin d)
    linear_combination this

end QOU.HyperbolicVolume.TruncatedTetrahedron
