import Mathlib.Tactic

set_option autoImplicit false

namespace QOU.HyperbolicVolume

/-- **The sign identity behind the fan decomposition.** With `s_i` the position of a point
relative to the spokes from `o`, `K_ij` twice the signed areas of the triangles `(o, v_i, v_j)`
and `e_ij = s_j − s_i + K_ij` its position relative to the edges, a generic point lies in the
triangle exactly as often as the positive fans cover it minus the negative ones. -/
theorem fan_sign_identity {s1 s2 s3 K12 K23 K31 : ℝ}
    (hrel : K23 * s1 + K31 * s2 + K12 * s3 = 0) (harea : 0 < K12 + K23 + K31)
    (h1 : s1 ≠ 0) (h2 : s2 ≠ 0) (h3 : s3 ≠ 0)
    (g12 : s2 - s1 + K12 ≠ 0) (g23 : s3 - s2 + K23 ≠ 0) (g31 : s1 - s3 + K31 ≠ 0) :
    (if 0 < s2 - s1 + K12 ∧ 0 < s3 - s2 + K23 ∧ 0 < s1 - s3 + K31 then 1 else 0 : ℕ)
      + ((if s1 < 0 ∧ 0 < s2 ∧ s2 - s1 + K12 < 0 then 1 else 0)
        + (if s2 < 0 ∧ 0 < s3 ∧ s3 - s2 + K23 < 0 then 1 else 0)
        + (if s3 < 0 ∧ 0 < s1 ∧ s1 - s3 + K31 < 0 then 1 else 0))
    = (if 0 < s1 ∧ s2 < 0 ∧ 0 < s2 - s1 + K12 then 1 else 0)
      + (if 0 < s2 ∧ s3 < 0 ∧ 0 < s3 - s2 + K23 then 1 else 0)
      + (if 0 < s3 ∧ s1 < 0 ∧ 0 < s1 - s3 + K31 then 1 else 0) := by
  have key : (s2 - s1 + K12) * s3 + (s3 - s2 + K23) * s1 + (s1 - s3 + K31) * s2 = 0 := by
    linear_combination hrel
  rcases h1.lt_or_gt with a1 | a1 <;> rcases h2.lt_or_gt with a2 | a2 <;>
    rcases h3.lt_or_gt with a3 | a3 <;> rcases g12.lt_or_gt with b1 | b1 <;>
    rcases g23.lt_or_gt with b2 | b2 <;> rcases g31.lt_or_gt with b3 | b3 <;>
    simp only [a1, a2, a3, b1, b2, b3, not_lt_of_gt, true_and, and_true, if_true,
      if_false, false_and, and_false] <;>
    first
    | rfl
    | (exfalso; nlinarith [key, harea])

end QOU.HyperbolicVolume
