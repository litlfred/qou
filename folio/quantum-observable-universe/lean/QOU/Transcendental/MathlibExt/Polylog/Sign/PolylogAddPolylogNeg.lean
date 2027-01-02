import QOU.Transcendental.MathlibExt.Polylog.Sign.RePolylogPosOfQuarterLt

/-!
# `Sign`, step 17 of 23: `polylog_add_polylog_neg`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 polylog_add_polylog_neg
-/

namespace Polylog
open Complex

/-- Duplication `Li_m(z) + Li_m(-z) = 2^{1-m} Li_m(z²)`. -/
theorem polylog_add_polylog_neg {m : ℕ} (hm : 2 ≤ m) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    polylog m z + polylog m (-z) = 2 / 2 ^ m * polylog m (z ^ 2) := by
  have h1 := summable_term_of_norm_le hz hm
  have h2 := summable_term_of_norm_le (z := -z) (by rwa [norm_neg]) hm
  have hinj : Function.Injective fun k : ℕ => 2 * k + 1 := fun a b h => by simp at h; omega
  rw [polylog_eq_tsum_term, polylog_eq_tsum_term, ← h1.tsum_add h2,
    ← hinj.tsum_eq (f := fun n => term m z n + term m (-z) n), polylog_eq_tsum_term, ← tsum_mul_left]
  · refine tsum_congr fun k => ?_
    have he : Even (2 * k + 1 + 1) := ⟨k + 1, by ring⟩
    simp only [term, he.neg_pow]
    rw [← pow_mul, show 2 * (k + 1) = 2 * k + 1 + 1 by ring,
      show ((2 * k + 1 + 1 : ℕ) : ℂ) = 2 * ((k + 1 : ℕ) : ℂ) by push_cast; ring, mul_pow]
    have : ((k + 1 : ℕ) : ℂ) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero k
    field_simp; ring
  · intro n hn
    by_contra hc
    refine hn ?_
    have ho : Odd (n + 1) := by
      rcases Nat.even_or_odd n with h | ⟨k, h⟩
      · exact h.add_one
      · exact absurd ⟨k, h.symm⟩ hc
    simp only [term, ho.neg_pow]; ring

end Polylog
