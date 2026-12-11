import QOU.Transcendental.BraidKnotOctonion.Li2qUniqueness
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The archimedean `Li₂^q` tower is not additive

Second half of [`prop:delta-pre-archimedean`](../../../../nuclear-interactions/delta-pre-archimedean.md).
The archimedean realisation `τ` named there is the symmetric `q`-dilogarithm tower
summed at a real point,

  `τ(z) = Σ_{n ≥ 1} zⁿ / (n · [n]_q)`,   `[n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`,

with `[n]_q = QOU.BraidKnot.symQInt q n` and the summand of `QOU.BraidKnot.li2qTrunc`
(`Li2qUniqueness.lean`); `li2qTrunc q z N` is its truncation at level `N`.

For every real `q > 0`, `q ≠ 1`, this `τ` is not additive: `τ(1/4 + 1/4) ≠ τ(1/4) + τ(1/4)`.
The reason is the quadratic term. For `n ≥ 1` one has `[n]_q ≥ 1`, so the series converges
for `0 ≤ z < 1` (geometric rate), and
`τ(1/2) − 2 τ(1/4) = Σ_n (2ⁿ − 2) 4⁻ⁿ / (n [n]_q)`, a sum of nonnegative terms whose
`n = 2` term `1/(16 [2]_q)` is positive. By `map_sub_iff_map_add`
(`QOU.Confinement.delta_pre_archimedean`) a map that commutes with every subtraction is
additive, so `τ` fails `τ(a − b) = τ(a) − τ(b)` for some `a, b`; concretely it fails at
`a = 1/2`, `b = 1/4`, which is the instance proved here.

Archimedean step: T2 `li2q_tower_not_additive` (the integer-index tower summed at the
points `1/4` and `1/2`, with the geometric rate `[n]_q ≥ 1`).

-- Ref: [leitner2026] prop:delta-pre-archimedean
-- Ref: [kirillov1995] Kirillov, Dilogarithm identities (the q-dilogarithm series)
-/

namespace QOU.ParticleInteractions

open QOU.BraidKnot

/-- **The archimedean realisation does not commute with the delta.** Let `q > 0`,
`q ≠ 1`, and let `τ` be the `Li₂^q` tower `τ(z) = Σ' n, zⁿ / (n [n]_q)`. Then `τ` is not
additive, with the witness `τ(1/4 + 1/4) ≠ τ(1/4) + τ(1/4)`, and therefore it does not
commute with all subtractions. -/
theorem li2q_tower_not_additive (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) (τ : ℝ → ℝ)
    (hτ : ∀ z, τ z = ∑' n : ℕ, z ^ n / ((n : ℝ) * symQInt q n)) :
    τ (1 / 4 + 1 / 4) ≠ τ (1 / 4) + τ (1 / 4) ∧ ¬ ∀ a b : ℝ, τ (a - b) = τ a - τ b := by
  -- `[n]_q ≥ 1` for `n ≥ 1`, first for `p > 1`, then for `q` by the bar symmetry `q ↦ q⁻¹`.
  have hbig : ∀ p : ℝ, 1 < p → ∀ n : ℕ, 1 ≤ n → 1 ≤ symQInt p n := by
    intro p hp n hn
    have hp0 : 0 < p := by linarith
    have hden : 0 < p - p⁻¹ := by
      have : p⁻¹ < 1 := inv_lt_one_of_one_lt₀ hp
      linarith
    have hpn : p ≤ p ^ n := by
      simpa using pow_le_pow_right₀ hp.le hn
    have hpn' : (p ^ n)⁻¹ ≤ p⁻¹ := inv_anti₀ hp0 hpn
    unfold symQInt
    rw [zpow_neg, zpow_natCast, le_div_iff₀ hden]
    linarith
  have hS : ∀ n : ℕ, 1 ≤ n → 1 ≤ symQInt q n := by
    rcases lt_or_gt_of_ne hq1 with h | h
    · intro n hn
      have hqi : 1 < q⁻¹ := (one_lt_inv₀ hq).mpr h
      have hsym : symQInt q⁻¹ n = symQInt q n := by
        unfold symQInt
        rw [inv_zpow', inv_zpow', neg_neg, inv_inv, ← neg_sub (q ^ (n : ℤ)),
          ← neg_sub q, neg_div_neg_eq]
      rw [← hsym]
      exact hbig _ hqi n hn
    · exact hbig q h
  -- The summand and its bounds.
  set t : ℝ → ℕ → ℝ := fun z n => z ^ n / ((n : ℝ) * symQInt q n) with ht
  have hden_pos : ∀ n : ℕ, 1 ≤ n → 1 ≤ (n : ℝ) * symQInt q n := by
    intro n hn
    have h1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    nlinarith [hS n hn]
  have hnonneg : ∀ z : ℝ, 0 ≤ z → ∀ n, 0 ≤ t z n := by
    intro z hz n
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp [ht]
    · exact div_nonneg (pow_nonneg hz n) (by linarith [hden_pos n hn])
  have hle : ∀ z : ℝ, 0 ≤ z → ∀ n, t z n ≤ z ^ n := by
    intro z hz n
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp [ht]
    · exact div_le_self (pow_nonneg hz n) (hden_pos n hn)
  have hsum : ∀ z : ℝ, 0 ≤ z → z < 1 → Summable (t z) := fun z hz hz1 =>
    Summable.of_nonneg_of_le (hnonneg z hz) (hle z hz) (summable_geometric_of_lt_one hz hz1)
  have hA := hsum (1 / 2) (by norm_num) (by norm_num)
  have hB := hsum (1 / 4) (by norm_num) (by norm_num)
  -- `τ(1/2) − 2 τ(1/4)` is a positive sum.
  have hdiff_nonneg : ∀ n, 0 ≤ t (1 / 2) n - 2 * t (1 / 4) n := by
    intro n
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp [ht]
    · have hd : 0 < (n : ℝ) * symQInt q n := by linarith [hden_pos n hn]
      simp only [ht]
      rw [mul_div_assoc', ← sub_div]
      apply div_nonneg _ hd.le
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      have h2 : (1 : ℝ) ≤ 2 ^ m := one_le_pow₀ (by norm_num)
      have e1 : ((1 : ℝ) / 2) ^ (m + 1) = 2 ^ m * ((1 : ℝ) / 4) ^ (m + 1) * 2 := by
        rw [show ((1 : ℝ) / 2) = 2 * (1 / 4) by norm_num, mul_pow, pow_succ (2 : ℝ)]
        ring
      rw [e1]
      have : (0 : ℝ) ≤ ((1 : ℝ) / 4) ^ (m + 1) := by positivity
      nlinarith
  have hdiff_pos : 0 < t (1 / 2) 2 - 2 * t (1 / 4) 2 := by
    have hd : 0 < (2 : ℝ) * symQInt q 2 := by
      have := hden_pos 2 (by norm_num); push_cast at this; linarith
    simp only [ht]
    push_cast
    rw [mul_div_assoc', ← sub_div]
    apply div_pos _ hd
    norm_num
  have hpos : 0 < ∑' n, (t (1 / 2) n - 2 * t (1 / 4) n) :=
    (hA.sub (hB.mul_left 2)).tsum_pos hdiff_nonneg 2 hdiff_pos
  rw [hA.tsum_sub (hB.mul_left 2), tsum_mul_left] at hpos
  have hnotadd : τ (1 / 4 + 1 / 4) ≠ τ (1 / 4) + τ (1 / 4) := by
    intro h
    rw [show (1 : ℝ) / 4 + 1 / 4 = 1 / 2 by norm_num, hτ, hτ] at h
    have h' : (∑' n, t (1 / 2) n) = ∑' n, t (1 / 4) n + ∑' n, t (1 / 4) n := h
    linarith
  refine ⟨hnotadd, ?_⟩
  -- The instance `a = 1/2, b = 1/4` of `map_sub_iff_map_add`: commuting with this one
  -- subtraction would force `τ(1/2) = 2 τ(1/4)`.
  intro h
  apply hnotadd
  have h1 := h (1 / 2) (1 / 4)
  rw [show (1 : ℝ) / 2 - 1 / 4 = 1 / 4 by norm_num] at h1
  rw [show (1 : ℝ) / 4 + 1 / 4 = 1 / 2 by norm_num]
  linarith

end QOU.ParticleInteractions
