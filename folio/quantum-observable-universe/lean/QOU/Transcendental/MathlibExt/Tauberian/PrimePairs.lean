import QOU.Transcendental.MathlibExt.Tauberian.PrimeWindowCount
import QOU.Core.Tauberian.Matching
import QOU.Core.Tauberian.WindowPairs
import Mathlib.Analysis.PSeries

/-!
# Pairs of primes with a prescribed ratio

For `s > 0`, `ε > 0` and every modulus `N` there are disjoint pairs of primes `p, q ≡ 1 mod N` with
`|log q - log p - s| < ε`, such that the sum of `p ^ (-β)` over the pairs is as large as one wants, for each `β ≤ 1`
(`exists_prime_pairs`). This follows from the lower bound `exists_card_window` for the primes in short windows. The choice of the
pairs is algebra (`exists_matching`, `isPairs_biUnion`).

Archimedean step: T3 `exists_prime_pairs`
-/

set_option autoImplicit false

namespace Tauberian

open Filter Topology

/-- **Pairs of primes with a prescribed ratio.** For `s > 0`, `ε > 0`, `β ≤ 1` and a modulus `N` there are finitely
many disjoint pairs of large primes `p, q ≡ 1 mod N` with `|log q - log p - s| < ε`, for which the sum of `p ^ (-β)`
exceeds any given bound. -/
theorem exists_prime_pairs (N : ℕ) [NeZero N] {s ε : ℝ} (hs : 0 < s) (hε : 0 < ε) (m : ℕ) {β : ℝ} (hβ : β ≤ 1)
    (C : ℝ) : ∃ T, IsPairs (fun n => Real.log n) N s ε m T ∧ C ≤ ∑ t ∈ T, (t.1 : ℝ) ^ (-β) := by
  set δ := min (ε / 2) (s / 2) with hδ
  have hδ0 : 0 < δ := lt_min (half_pos hε) (half_pos hs)
  have hδε : 2 * δ ≤ ε := by have := min_le_left (ε / 2) (s / 2); linarith
  have hδs : 2 * δ ≤ s := by have := min_le_right (ε / 2) (s / 2); linarith
  obtain ⟨c, hc, h1⟩ := exists_card_window N hδ0
  obtain ⟨Y₀, hY⟩ := eventually_atTop.1 h1
  set Y := max Y₀ (Real.log (m + 1) + δ + 1) with hYd
  have hY1 : 1 ≤ Y := by
    have := le_max_right Y₀ (Real.log (m + 1) + δ + 1)
    have := Real.log_nonneg (by have := m.cast_nonneg (α := ℝ); linarith : (1 : ℝ) ≤ m + 1)
    linarith
  -- the windows
  choose T hT1 hT2 hT3 hT4 using fun k : ℕ =>
    exists_matching (primeWindow N δ (Y + k * (2 * s))) (primeWindow N δ (Y + k * (2 * s) + s))
  have hW : ∀ k, ∀ t ∈ T k, InWindows (fun n => Real.log n) δ s Y k t := fun k t ht =>
    ⟨(mem_primeWindow.1 (hT1 k t ht).1).1, (mem_primeWindow.1 (hT1 k t ht).2).1⟩
  have large : ∀ (k : ℕ) {p : ℕ} {u : ℝ}, 0 ≤ u → p ∈ primeWindow N δ (Y + k * (2 * s) + u) → m < p := by
    intro k p u hu hp
    obtain ⟨a, b, -⟩ := mem_primeWindow.1 hp
    have h2 := (exp_lt_of_mem a b.pos).1
    have h3 : (m : ℝ) + 1 ≤ Real.exp (Y + k * (2 * s) + u - δ) := by
      rw [← Real.log_le_iff_le_exp (by positivity)]
      have := le_max_right Y₀ (Real.log (m + 1) + δ + 1)
      have : 0 ≤ (k : ℝ) * (2 * s) := by positivity
      linarith
    have : (m : ℝ) < p := by linarith
    exact_mod_cast this
  have weight : ∀ k : ℕ, c * Real.exp (-(2 * δ)) / (Y + s + δ + k * (2 * s)) ≤ ∑ t ∈ T k, (t.1 : ℝ) ^ (-β) := by
    intro k
    set y := Y + k * (2 * s) with hy
    have hk : 0 ≤ (k : ℝ) * (2 * s) := by positivity
    have y1 : 1 ≤ y := by linarith
    have hYy : Y₀ ≤ y := by have := le_max_left Y₀ (Real.log (m + 1) + δ + 1); linarith
    have h2 : ∀ t ∈ T k, Real.exp (-(y + δ)) ≤ (t.1 : ℝ) ^ (-β) := fun t ht => by
      obtain ⟨a, b, -⟩ := mem_primeWindow.1 (hT1 k t ht).1
      have hp1 : (1 : ℝ) ≤ t.1 := by exact_mod_cast b.pos
      calc Real.exp (-(y + δ)) ≤ (t.1 : ℝ)⁻¹ := by
            rw [Real.exp_neg]
            exact inv_anti₀ (by linarith) (exp_lt_of_mem a b.pos).2.le
        _ = (t.1 : ℝ) ^ (-1 : ℝ) := (Real.rpow_neg_one _).symm
        _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hp1 (by linarith)
    have h3 := Finset.card_nsmul_le_sum _ _ _ h2
    have h4 : c * Real.exp y / (y + s) ≤ (T k).card := by
      rw [hT4, Nat.cast_min]
      refine le_min ?_ ?_
      · exact (div_le_div_of_nonneg_left (by positivity) (by linarith) (by linarith)).trans (hY y hYy)
      · refine le_trans ?_ (hY (y + s) (by linarith))
        exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 (by linarith)) hc.le)
          (by linarith)
    rw [nsmul_eq_mul] at h3
    refine le_trans ?_ (le_trans (mul_le_mul_of_nonneg_right h4 (Real.exp_pos _).le) h3)
    rw [div_mul_eq_mul_div, mul_assoc c, ← Real.exp_add]
    refine (div_le_div_of_nonneg_left (by positivity) (by linarith)
      (by linarith : y + s ≤ Y + s + δ + k * (2 * s))).trans ?_
    exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 (by linarith)) hc.le) (by linarith)
  -- the weights are not summable
  have div : Tendsto (fun n : ℕ => ∑ k ∈ Finset.range n, c * Real.exp (-(2 * δ)) / (Y + s + δ + k * (2 * s))) atTop
      atTop := by
    have hD : 0 < Y + s + δ := by linarith
    refine (not_summable_iff_tendsto_nat_atTop_of_nonneg fun k => by positivity).1 fun h => ?_
    have h5 : Summable fun k : ℕ => c * Real.exp (-(2 * δ)) / (Y + s + δ + 2 * s) * (1 / ((k + 1 : ℕ) : ℝ)) := by
      refine Summable.of_nonneg_of_le (fun k => by positivity) (fun k => ?_) h
      rw [div_mul_div_comm, mul_one]
      refine div_le_div_of_nonneg_left (by positivity) (by positivity) ?_
      push_cast
      have := k.cast_nonneg (α := ℝ)
      nlinarith
    have h6 := (summable_mul_left_iff (by positivity)).1 h5
    exact Real.not_summable_one_div_natCast ((summable_nat_add_iff 1).1 h6)
  obtain ⟨n, hn⟩ := (div.eventually_ge_atTop C).exists
  refine ⟨(Finset.range n).biUnion T, isPairs_biUnion hs hδs hW hδε
    (fun k t ht => ⟨(mem_primeWindow.1 (hT1 k t ht).1).2.1, (mem_primeWindow.1 (hT1 k t ht).2).2.1⟩)
    (fun k t ht => ⟨(mem_primeWindow.1 (hT1 k t ht).1).2.2, (mem_primeWindow.1 (hT1 k t ht).2).2.2⟩)
    (fun k t ht => ⟨large k le_rfl (by rw [add_zero]; exact (hT1 k t ht).1), large k hs.le (hT1 k t ht).2⟩)
    hT2 hT3 _, ?_⟩
  rw [Finset.sum_biUnion fun k _ l _ hkl => disjoint_windowPairs hs hδs hW hkl]
  exact hn.trans (Finset.sum_le_sum fun k _ => weight k)

end Tauberian
