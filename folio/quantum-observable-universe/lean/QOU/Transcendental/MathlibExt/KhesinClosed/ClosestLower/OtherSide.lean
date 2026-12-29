import QOU.Transcendental.MathlibExt.KhesinClosed.ClosestLower.SameSide

/-!
# Two almost straight curves near a closest pair of points: `other_side`

One step towards `closest_lower`; see `ClosestLower.lean`.

Archimedean step: T2 other_side
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {Q : E →ₗ[ℝ] E →ₗ[ℝ] ℝ} {c K M d : ℝ} {p q : E}

/-- Times with opposite signs. -/
theorem other_side (h : Straight Q c K d p q) (hc : 0 < c) (hc1 : c ≤ 1) (hK : 1 ≤ K) (hM : 0 ≤ M)
    (hMc : 8 * K ^ 2 ≤ c ^ 2 * M ^ 2) (hd : 0 ≤ d) {σ τ : ℝ} (hst : σ * τ ≤ 0) :
    |σ| + |τ| ≤ M * (‖σ • p - τ • q‖ + d) := by
  refine sq_bound hc hK hM hMc (norm_nonneg _) hd ?_
  have e1 : Q (σ • p - τ • q) (σ • p - τ • q) = Q p p * σ ^ 2 + Q q q * τ ^ 2 -
      2 * (σ * τ * Q p q) := by
    simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul, h.symm]
    ring
  have h1 := h.upper (σ • p - τ • q)
  have h2 : σ * τ * Q p q ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hst h.angle
  have h3 : c * σ ^ 2 ≤ Q p p * σ ^ 2 := by gcongr; exact h.fst
  have h4 : c * τ ^ 2 ≤ Q q q * τ ^ 2 := by gcongr; exact h.snd
  have h5 : c * (c * σ ^ 2 + c * τ ^ 2) ≤ c * (K * ‖σ • p - τ • q‖ ^ 2) := by gcongr; linarith
  have h11 : c * (K * ‖σ • p - τ • q‖ ^ 2) ≤ K * ‖σ • p - τ • q‖ ^ 2 :=
    mul_le_of_le_one_left (by positivity) hc1
  have h12 : (|σ| + |τ|) ^ 2 ≤ 2 * (σ ^ 2 + τ ^ 2) := by
    nlinarith [sq_nonneg (|σ| - |τ|), sq_abs σ, sq_abs τ]
  have h13 : c ^ 2 * (|σ| + |τ|) ^ 2 ≤ c ^ 2 * (2 * (σ ^ 2 + τ ^ 2)) := by gcongr
  linarith [sq_nonneg (K * d), mul_nonneg (zero_le_one.trans hK) (sq_nonneg ‖σ • p - τ • q‖)]

end MathlibExt.KhesinClosed
