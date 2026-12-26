import QOU.Transcendental.MassTheory.QSeriesTwoSided
import QOU.Transcendental.MassTheory.QRogersPentagonEstimate

/-!
# The `q`-dilogarithm against the dilogarithm, two-sided

`0 ≤ Li₂ z - Li₂^q z ≤ (x/6)(z/(1-z) - Li₂ z)` for `0 ≤ z < 1` and `q > 0`, with `x = (q - 1)²/q`.

Archimedean step: T2 liTwo_sub_bounds (the case `w = zⁿ/n` of `QSeriesTwoSided.weighted_sub_bounds`).
-/

namespace QOU.Transcendental.MassTheory.LiTwoTwoSided

open SymQIntReciprocalBound QRogersPentagonEstimate QSeriesTwoSided
open QPochhammer (LiTwo)

theorem liTwo_sub_bounds {q z : ℝ} (hq : 0 < q) (h0 : 0 ≤ z) (h1 : z < 1) :
    0 ≤ LiTwo z - Li2q q z ∧
      LiTwo z - Li2q q z ≤ (q - 1) ^ 2 / q / 6 * (z / (1 - z) - LiTwo z) := by
  have hn : ∀ n : ℕ, (0 : ℝ) < (n : ℝ) + 1 := fun n => by positivity
  have hG : HasSum (fun n : ℕ => z ^ (n + 1)) (z / (1 - z)) := by
    simpa [pow_succ', div_eq_mul_inv] using (hasSum_geometric_of_lt_one h0 h1).mul_left z
  have hL : HasSum (fun n : ℕ => z ^ (n + 1) / ((n : ℝ) + 1) ^ 2) (LiTwo z) := by
    refine Summable.hasSum (Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_) hG.summable)
    exact div_le_self (by positivity) (by nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])
  have h := weighted_sub_bounds hq (w := fun n => z ^ (n + 1) / ((n : ℝ) + 1)) (F := LiTwo z)
    (M := z / (1 - z) - LiTwo z) (fun n => div_nonneg (by positivity) (hn n).le)
    (by convert hL using 2 with n; rw [← div_eq_mul_inv, div_div, sq])
    (by convert hG.sub hL using 2 with n; have := (hn n).ne'; field_simp)
  have e : ∑' n : ℕ, z ^ (n + 1) / ((n : ℝ) + 1) * (symQInt q (n + 1))⁻¹ = Li2q q z :=
    tsum_congr fun n => by rw [← div_eq_mul_inv, div_div]
  rwa [e] at h

end QOU.Transcendental.MassTheory.LiTwoTwoSided
