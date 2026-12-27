import QOU.Transcendental.MathlibExt.KhesinClosed.ClosestLower.StraightSwap

/-!
# Two almost straight curves near a closest pair of points: `sq_bound`

One step towards `closest_lower`; see `ClosestLower.lean`.

Archimedean step: T2 sq_bound
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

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

end MathlibExt.KhesinClosed
