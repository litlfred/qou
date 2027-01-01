import QOU.Transcendental.MathlibExt.KhesinClosed.ClosestLower.StraightSwap
import MathlibExt.CurvePieces.Times

/-!
# Two almost straight curves near a closest pair of points: `same_side`

One step towards `closest_lower`; see `ClosestLower.lean`.

Archimedean step: T2 same_side
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {Q : E →ₗ[ℝ] E →ₗ[ℝ] ℝ} {c K M d : ℝ} {p q : E}

/-- Times with the same sign. -/
theorem same_side (h : Straight Q c K d p q) (hc : 0 < c) (hc1 : c ≤ 1) (hK : 1 ≤ K) (hM : 0 ≤ M)
    (hMc : 8 * K ^ 2 ≤ c ^ 2 * M ^ 2) (hd : 0 ≤ d) {σ τ : ℝ} (hτ : |τ| ≤ 1)
    (hst : τ ^ 2 ≤ σ * τ) :
    |σ - τ| + |τ| * ‖p - q‖ ≤ M * (‖σ • p - τ • q‖ + d) := by
  refine sq_bound hc hK hM hMc (norm_nonneg _) hd ?_
  have e1 : Q (σ • p - τ • q) (σ • p - τ • q) = Q p p * (σ - τ) ^ 2 +
      (σ - τ) * τ * (Q p p - Q q q) + σ * τ * Q (p - q) (p - q) := by
    simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul, h.symm]
    ring
  have h1 := h.upper (σ • p - τ • q)
  have h2 := h.lower (p - q)
  have h4 : |(σ - τ) * τ * (Q p p - Q q q)| ≤ |σ - τ| * (K * d) := by
    rw [abs_mul, abs_mul]
    have := h.diff
    calc |σ - τ| * |τ| * |Q p p - Q q q| ≤ |σ - τ| * 1 * (K * d) := by gcongr
      _ = _ := by ring
  have h5 := neg_abs_le ((σ - τ) * τ * (Q p p - Q q q))
  have h6 : τ ^ 2 * (c * ‖p - q‖ ^ 2) ≤ σ * τ * Q (p - q) (p - q) :=
    mul_le_mul hst h2 (by positivity) ((sq_nonneg τ).trans hst)
  have h7 : c * (σ - τ) ^ 2 ≤ Q p p * (σ - τ) ^ 2 := by gcongr; exact h.fst
  set a := |σ - τ| with ha
  set b := |τ| * ‖p - q‖ with hb
  have ha2 : (σ - τ) ^ 2 = a ^ 2 := (sq_abs _).symm
  have hb2 : b ^ 2 = τ ^ 2 * ‖p - q‖ ^ 2 := by rw [hb, mul_pow, sq_abs]
  rw [ha2] at h7 e1
  -- `c a² + c b² ≤ K n² + a K d`
  have h8 : c * a ^ 2 + c * b ^ 2 ≤ K * ‖σ • p - τ • q‖ ^ 2 + a * (K * d) := by
    rw [hb2]; linarith
  have h9 : 2 * c * (a * (K * d)) ≤ c ^ 2 * a ^ 2 + K ^ 2 * d ^ 2 := by
    linarith [sq_nonneg (c * a - K * d)]
  have h10 : c * (c * a ^ 2 + c * b ^ 2) ≤ c * (K * ‖σ • p - τ • q‖ ^ 2 + a * (K * d)) := by gcongr
  have h11 : c * (K * ‖σ • p - τ • q‖ ^ 2) ≤ K * ‖σ • p - τ • q‖ ^ 2 :=
    mul_le_of_le_one_left (by positivity) hc1
  have h12 : (a + b) ^ 2 ≤ 2 * (a ^ 2 + b ^ 2) := by nlinarith [sq_nonneg (a - b)]
  have h13 : c ^ 2 * (a + b) ^ 2 ≤ c ^ 2 * (2 * (a ^ 2 + b ^ 2)) := by gcongr
  linarith [sq_nonneg (K * d), sq_nonneg (c * b),
    mul_nonneg (zero_le_one.trans hK) (sq_nonneg ‖σ • p - τ • q‖)]

end MathlibExt.KhesinClosed
