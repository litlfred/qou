import Mathlib.Tactic
import Mathlib.Algebra.Order.Field.GeomSum
import Mathlib.Algebra.Order.Ring.GeomSum

/-!
# `n ρⁿ ≤ ρ/(1 − ρ)²` by finite geometric sums

Moved out of `QOU.Transcendental.FormCQWalkLocatedCuts` by the per-theorem strangler (name,
statement unchanged; namespace `QOU.Transcendental.FormCQWalkLocatedCuts`). The old proof read
the bound off the `tsum` of `n ρⁿ`; this one is algebraic: for `n ≥ 1` the `n` terms `ρʲ`,
`j < n`, are each `≥ ρⁿ⁻¹`, so `n ρⁿ⁻¹ ≤ Σ_{j<n} ρʲ = (1 − ρⁿ)/(1 − ρ) ≤ 1/(1 − ρ)`, and
`1/(1 − ρ) ≤ 1/(1 − ρ)²` because `0 < 1 − ρ ≤ 1`. No limit, norm or `tsum` occurs.
-/

namespace QOU.Transcendental.FormCQWalkLocatedCuts

/-- `n ρⁿ ≤ ρ/(1 − ρ)²` for `0 ≤ ρ < 1`: one term of `Σ n ρⁿ`. -/
theorem nat_mul_pow_le {ρ : ℝ} (h0 : 0 ≤ ρ) (h1 : ρ < 1) (n : ℕ) :
    (n : ℝ) * ρ ^ n ≤ ρ / (1 - ρ) ^ 2 := by
  have hq : 0 < 1 - ρ := by linarith
  have hq1 : 1 - ρ ≤ 1 := by linarith
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp only [Nat.cast_zero, zero_mul]; positivity
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  -- (m+1) ρ^m ≤ Σ_{j ≤ m} ρ^j
  have hsum : ((m + 1 : ℕ) : ℝ) * ρ ^ m ≤ ∑ j ∈ Finset.range (m + 1), ρ ^ j := by
    have := Finset.card_nsmul_le_sum (Finset.range (m + 1)) (fun j => ρ ^ j) (ρ ^ m)
      (fun j hj => pow_le_pow_of_le_one h0 h1.le (by simpa [Nat.lt_succ_iff] using hj))
    simpa [nsmul_eq_mul] using this
  have hgeom : (∑ j ∈ Finset.range (m + 1), ρ ^ j) * (1 - ρ) = 1 - ρ ^ (m + 1) := by
    rw [mul_comm]; exact mul_neg_geom_sum ρ (m + 1)
  have hpow : 0 ≤ ρ ^ (m + 1) := pow_nonneg h0 _
  have hS : (∑ j ∈ Finset.range (m + 1), ρ ^ j) ≤ 1 / (1 - ρ) := by
    rw [le_div_iff₀ hq]; nlinarith
  have h2 : ((m + 1 : ℕ) : ℝ) * ρ ^ (m + 1) ≤ ρ * (1 / (1 - ρ)) := by
    calc ((m + 1 : ℕ) : ℝ) * ρ ^ (m + 1) = ρ * (((m + 1 : ℕ) : ℝ) * ρ ^ m) := by ring
      _ ≤ ρ * (1 / (1 - ρ)) := mul_le_mul_of_nonneg_left (hsum.trans hS) h0
  have h3 : ρ * (1 / (1 - ρ)) ≤ ρ / (1 - ρ) ^ 2 := by
    rw [mul_one_div, div_le_div_iff₀ hq (by positivity)]
    nlinarith [mul_nonneg h0 hq.le, mul_nonneg h0 (mul_nonneg hq.le (sub_nonneg.2 hq1))]
  exact h2.trans h3

end QOU.Transcendental.FormCQWalkLocatedCuts
