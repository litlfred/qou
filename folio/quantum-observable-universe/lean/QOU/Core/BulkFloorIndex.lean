import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Data.Set.Card
import Mathlib.Tactic

/-!
# The bulk floor index: the largest `n` with `x qⁿ ≤ ρ`

For `0 < x < ρ` and `q > 1` in an archimedean ordered commutative ring, the powers `x qⁿ` increase
without bound from `x`, so exactly one `n` has `x qⁿ ≤ ρ < x qⁿ⁺¹`. No logarithm is needed to name
it: it is the number of `n ≥ 1` with `x qⁿ ≤ ρ`. Over `ℝ` it is `⌊log(ρ/x)/log q⌋`.

Used by the inner limit of `QOU.Transcendental.MathlibExt.DilogPartBIteratedLimit`.
-/

namespace DilogPartBIteratedLimit

variable {K : Type*} [CommRing K] [LinearOrder K]

/-- The **bulk floor index** `n(q)`: the number of `n ≥ 1` with `x qⁿ ≤ ρ`, which for `q > 1` and
`0 < x < ρ` is the largest `n` with `x qⁿ ≤ ρ`. -/
noncomputable def nOfQ (x q ρ : K) : ℕ := {n : ℕ | x * q ^ (n + 1) ≤ ρ}.ncard

variable [IsStrictOrderedRing K] [Archimedean K]

/-- The index brackets the target: `x q^{n(q)} ≤ ρ < x q^{n(q)+1}`. Let `N` be the first `n` with
`ρ < x qⁿ⁺¹`; the powers increase, so the `n` counted by `nOfQ` are exactly those below `N`. -/
theorem nOfQ_spec {x ρ q : K} (hx0 : 0 < x) (hxρ : x < ρ) (hq1 : 1 < q) :
    x * q ^ nOfQ x q ρ ≤ ρ ∧ ρ < x * q ^ (nOfQ x q ρ + 1) := by
  have hmono : ∀ {a b : ℕ}, a ≤ b → x * q ^ a ≤ x * q ^ b := fun hab =>
    mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hq1.le hab) hx0.le
  have hex : ∃ n : ℕ, ρ < x * q ^ (n + 1) := by
    obtain ⟨k, hk⟩ := exists_lt_nsmul hx0 ρ
    obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (k : K) hq1
    refine ⟨n, lt_of_lt_of_le ?_ (hmono n.le_succ)⟩
    rw [nsmul_eq_mul, mul_comm] at hk
    exact hk.trans (mul_lt_mul_of_pos_left hn hx0)
  have hN : nOfQ x q ρ = Nat.find hex := by
    have hS : {n : ℕ | x * q ^ (n + 1) ≤ ρ} = ↑(Finset.range (Nat.find hex)) := by
      ext n
      simp only [Set.mem_setOf_eq, Finset.coe_range, Set.mem_Iio]
      refine ⟨fun h => ?_, fun h => not_lt.mp (Nat.find_min hex h)⟩
      by_contra hn
      exact absurd ((Nat.find_spec hex).trans_le (hmono (by omega))) h.not_gt
    rw [nOfQ, hS, Set.ncard_coe_finset, Finset.card_range]
  rw [hN]
  refine ⟨?_, Nat.find_spec hex⟩
  rcases Nat.eq_zero_or_pos (Nat.find hex) with h0 | h0
  · rw [h0, pow_zero, mul_one]; exact hxρ.le
  · have := not_lt.mp (Nat.find_min hex (Nat.sub_lt h0 one_pos))
    rwa [show Nat.find hex - 1 + 1 = Nat.find hex by omega] at this

/-- **Upper endpoint bound:** `x q^{n(q)} ≤ ρ`. -/
theorem nOfQ_mul_pow_le {x ρ q : K} (hx0 : 0 < x) (hxρ : x < ρ) (hq1 : 1 < q) :
    x * q ^ nOfQ x q ρ ≤ ρ :=
  (nOfQ_spec hx0 hxρ hq1).1

/-- **Lower endpoint bound:** `ρ < x q^{n(q)} · q`; over a field, `ρ/q < x q^{n(q)}`. -/
theorem lt_nOfQ_mul_pow_mul {x ρ q : K} (hx0 : 0 < x) (hxρ : x < ρ) (hq1 : 1 < q) :
    ρ < x * q ^ nOfQ x q ρ * q := by
  rw [mul_assoc, ← pow_succ]
  exact (nOfQ_spec hx0 hxρ hq1).2

end DilogPartBIteratedLimit
