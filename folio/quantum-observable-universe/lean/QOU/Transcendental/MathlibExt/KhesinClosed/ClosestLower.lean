import QOU.Transcendental.MathlibExt.KhesinClosed.PairGrowth

/-!
# Two almost straight curves near a closest pair of points

Let `p` and `q` be two vectors of almost the same length for a scalar product `Q`, with
`Q p q ≥ 0`. The length of `σ p - τ q` bounds the difference of the times, and the smaller time
multiplied by `|p - q|` (`same_side`, `other_side`). A point at which the distance is smallest turns
this into a lower bound for the distance of two curves with these velocities (`closest_lower`).

Archimedean step: T2 closest_lower
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A scalar product comparable to the norm, and two vectors of almost the same length. -/
structure Straight (Q : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (c K d : ℝ) (p q : E) : Prop where
  symm : Q p q = Q q p
  lower : ∀ x, c * ‖x‖ ^ 2 ≤ Q x x
  upper : ∀ x, Q x x ≤ K * ‖x‖ ^ 2
  fst : c ≤ Q p p
  snd : c ≤ Q q q
  diff : |Q p p - Q q q| ≤ K * d
  angle : 0 ≤ Q p q

lemma Straight.swap {Q : E →ₗ[ℝ] E →ₗ[ℝ] ℝ} {c K d : ℝ} {p q : E} (h : Straight Q c K d p q) :
    Straight Q c K d q p :=
  ⟨h.symm.symm, h.lower, h.upper, h.snd, h.fst, by rw [abs_sub_comm]; exact h.diff,
    by rw [← h.symm]; exact h.angle⟩

lemma sq_bound {c K M X n d : ℝ} (hc : 0 < c) (hK : 1 ≤ K) (hM : 0 ≤ M)
    (hMc : 8 * K ^ 2 ≤ c ^ 2 * M ^ 2) (hn : 0 ≤ n) (hd : 0 ≤ d)
        (h : c ^ 2 * X ^ 2 ≤ 8 * (K * n ^ 2 + K ^ 2 * d ^ 2)) :
    X ≤ M * (n + d) := by
  refine le_of_sq_le_sq ?_ (by positivity)
  have h1 : 8 * (K * n ^ 2 + K ^ 2 * d ^ 2) ≤ 8 * K ^ 2 * (n + d) ^ 2 := by
    have : K * n ^ 2 ≤ K ^ 2 * n ^ 2 := by gcongr; nlinarith
    nlinarith [mul_nonneg (sq_nonneg K) (mul_nonneg hn hd)]
  have h2 : 8 * K ^ 2 * (n + d) ^ 2 ≤ c ^ 2 * M ^ 2 * (n + d) ^ 2 := by gcongr
  have h3 : c ^ 2 * X ^ 2 ≤ c ^ 2 * (M * (n + d)) ^ 2 := by nlinarith
  exact le_of_mul_le_mul_left h3 (by positivity)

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

omit [NormedSpace ℝ E] in
/-- A lower bound for a vector `w` close to `z + w₀`, if `|z| = d ≤ |w|`. -/
theorem closest_lower {X C δ : ℝ} {w w₀ z : E} (hM : 1 ≤ M) (hX : X ≤ M * (‖w₀‖ + d))
    (hz : ‖z‖ = d) (hw : d ≤ ‖w‖) (hX0 : 0 ≤ X)
    (he : ‖w - (z + w₀)‖ ≤ δ * C * (d + X)) (hδ : 2 * (δ * C * M) ≤ 1) :
    d + X ≤ (10 * M) * ‖w‖ := by
  have h1 : ‖w₀‖ ≤ ‖w‖ + ‖z‖ + ‖w - (z + w₀)‖ := by
    calc ‖w₀‖ = ‖w - z - (w - (z + w₀))‖ := by congr 1; abel
      _ ≤ _ := (norm_sub_le _ _).trans (by gcongr; exact norm_sub_le _ _)
  have hd : 0 ≤ d := hz ▸ norm_nonneg _
  have h2 : X ≤ M * (‖w‖ + 2 * d) + (δ * C * M) * (d + X) := by
    calc X ≤ M * (‖w₀‖ + d) := hX
      _ ≤ M * (‖w‖ + d + δ * C * (d + X) + d) := by gcongr; linarith
      _ = _ := by ring
  have h3 : (δ * C * M) * (d + X) ≤ 1 / 2 * (d + X) := by gcongr; linarith
  have h4 : M * (‖w‖ + 2 * d) ≤ M * (3 * ‖w‖) := by gcongr; linarith
  nlinarith [norm_nonneg w]

end MathlibExt.KhesinClosed
