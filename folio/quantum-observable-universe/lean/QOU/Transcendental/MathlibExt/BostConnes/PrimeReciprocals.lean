import Mathlib.NumberTheory.LSeries.PrimesInAP
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# The reciprocals of the primes in a residue class are not summable

For `a` a unit modulo `q`, `Σ 1/p` over the primes `p ≡ a (mod q)` diverges
(`not_summable_one_div_residueClass`), so `∏ (1 - c/p)` over finitely many of them can be made as small as
wanted, for `0 < c ≤ 1` (`exists_prod_lt`). Mathlib has the divergence of `Σ log p / p`; the step to `Σ 1/p`
uses the lower bound of the Dirichlet series of the von Mangoldt function near `1`.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Real
open ArithmeticFunction (vonMangoldt vonMangoldt_apply_prime)

variable {q : ℕ} [NeZero q] {a : ZMod q}

/-- `1/p` on the primes `p ≡ a (mod q)`, and `0` elsewhere. -/
noncomputable def recip (a : ZMod q) (n : ℕ) : ℝ :=
  if n.Prime ∧ (n : ZMod q) = a then (n : ℝ)⁻¹ else 0

omit [NeZero q] in
theorem recip_nonneg (a : ZMod q) (n : ℕ) : 0 ≤ recip a n := by
  unfold recip; split_ifs <;> positivity

theorem not_summable_recip (ha : IsUnit a) : ¬ Summable (recip a) := by
  intro H
  obtain ⟨C, hC⟩ := ArithmeticFunction.vonMangoldt.LSeries_residueClass_lower_bound ha
  set κ : ℝ := (q.totient : ℝ)⁻¹ with hκ
  have hκ0 : 0 < κ := inv_pos.2 (by exact_mod_cast Nat.totient_pos.2 (NeZero.pos q))
  have hnp := ArithmeticFunction.vonMangoldt.summable_residueClass_non_primes_div a
  obtain ⟨s, hs⟩ := (summable_iff_vanishing_norm.1 H) (κ / 2) (by positivity)
  set P : ℕ → ℝ := fun n => (if n.Prime then 0 else ArithmeticFunction.vonMangoldt.residueClass a n) / n with hP
  set K : ℝ := ∑ n ∈ s, recip a n * log n with hK
  -- the bound for each `δ`
  have key : ∀ δ : ℝ, 0 < δ → δ ≤ 1 → κ / δ - C ≤ ∑' n, P n + K + (κ / 2) / δ := by
    intro δ hδ hδ1
    have h1 := hC (x := 1 + δ) ⟨by linarith, by linarith⟩
    rw [add_sub_cancel_left] at h1
    refine h1.trans ?_
    have hP0 : ∀ n, 0 ≤ P n := fun n => by
      have := ArithmeticFunction.vonMangoldt.residueClass_nonneg a n
      simp only [hP]; split_ifs <;> positivity
    suffices H' : ∀ t : Finset ℕ, ∑ n ∈ t, ArithmeticFunction.vonMangoldt.residueClass a n /
        (n : ℝ) ^ (1 + δ) ≤ ∑' n, P n + K + (κ / 2) / δ from
      tsum_le_of_sum_le' (by simpa using H' ∅) H'
    intro t
    have hterm : ∀ n, ArithmeticFunction.vonMangoldt.residueClass a n / (n : ℝ) ^ (1 + δ) ≤
        P n + ((if n ∈ s then recip a n * log n else 0) + (if n ∈ s then 0 else recip a n / δ)) := by
      intro n
      have hr := recip_nonneg a n
      have hv := ArithmeticFunction.vonMangoldt.residueClass_nonneg a n
      rcases Nat.eq_zero_or_pos n with rfl | hn
      · simp [ArithmeticFunction.vonMangoldt.residueClass_apply_zero, hP, recip]
      have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
      have hn0 : (0 : ℝ) < n := by linarith
      have hle : (n : ℝ) ≤ (n : ℝ) ^ (1 + δ) := by
        conv_lhs => rw [← rpow_one (n : ℝ)]
        exact rpow_le_rpow_of_exponent_le hn1 (by linarith)
      by_cases hp : n.Prime
      · by_cases hna : (n : ZMod q) = a
        · have hval : ArithmeticFunction.vonMangoldt.residueClass a n = log n := by
            rw [ArithmeticFunction.vonMangoldt.residueClass, Set.indicator_of_mem (by exact hna),
              vonMangoldt_apply_prime hp]
          have hrec : recip a n = (n : ℝ)⁻¹ := if_pos ⟨hp, hna⟩
          have hP' : P n = 0 := by simp [hP, hp]
          rw [hval, hP', zero_add, hrec]
          split_ifs with hns
          · rw [add_zero, inv_mul_eq_div]
            exact div_le_div_of_nonneg_left (log_nonneg hn1) hn0 hle
          · rw [zero_add, rpow_add hn0, rpow_one, div_eq_mul_inv, mul_inv]
            have hl := log_le_rpow_div hn0.le hδ
            have hpos := rpow_pos_of_pos hn0 δ
            rw [div_eq_mul_inv, mul_left_comm]
            refine mul_le_mul_of_nonneg_left ?_ (by positivity)
            rw [← div_eq_mul_inv, div_le_iff₀ hpos, inv_mul_eq_div]
            exact hl
        · have hval : ArithmeticFunction.vonMangoldt.residueClass a n = 0 :=
            Set.indicator_of_notMem (by exact hna) _
          rw [hval, zero_div]
          have := hP0 n
          have hl := log_nonneg hn1
          split_ifs <;> positivity
      · have hrec : recip a n = 0 := if_neg fun h => hp h.1
        simp only [hrec, zero_mul, zero_div, ite_self, add_zero, hP, if_neg hp]
        exact div_le_div_of_nonneg_left hv hn0 hle
    refine (Finset.sum_le_sum fun n _ => hterm n).trans ?_
    rw [Finset.sum_add_distrib, Finset.sum_add_distrib, add_assoc]
    refine add_le_add (hnp.sum_le_tsum t fun n _ => hP0 n) (add_le_add ?_ ?_)
    · rw [← Finset.sum_filter]
      refine Finset.sum_le_sum_of_subset_of_nonneg (fun n hn => (Finset.mem_filter.1 hn).2)
        fun n _ _ => ?_
      rcases Nat.eq_zero_or_pos n with rfl | hn
      · simp
      · exact mul_nonneg (recip_nonneg a n) (log_nonneg (by exact_mod_cast hn))
    · have e : ∑ n ∈ t, (if n ∈ s then 0 else recip a n / δ) =
          (∑ n ∈ t.filter (· ∉ s), recip a n) / δ := by
        rw [Finset.sum_filter, Finset.sum_div]
        refine Finset.sum_congr rfl fun n _ => ?_
        by_cases hns : n ∈ s <;> simp [hns]
      rw [e]
      refine div_le_div_of_nonneg_right ((le_abs_self _).trans (hs _ ?_).le) hδ.le
      exact Finset.disjoint_left.2 fun n hn => (Finset.mem_filter.1 hn).2
  -- take `δ` small
  set B : ℝ := |∑' n, P n + K + C| + 1 with hB
  have hB0 : 0 < B := by positivity
  have hδ0 : 0 < min 1 (κ / 2 / (2 * B)) := lt_min one_pos (by positivity)
  have h1 := key _ hδ0 (min_le_left _ _)
  set δ := min 1 (κ / 2 / (2 * B)) with hδ
  have h2 : κ / 2 / δ ≤ B := by
    have e : κ / δ = κ / 2 / δ + κ / 2 / δ := by ring
    rw [e] at h1
    have := le_abs_self (∑' n, P n + K + C)
    linarith
  have h3 : 2 * B ≤ κ / 2 / δ := by
    rw [le_div_iff₀ hδ0]
    have := min_le_right 1 (κ / 2 / (2 * B))
    calc 2 * B * δ ≤ 2 * B * (κ / 2 / (2 * B)) := mul_le_mul_of_nonneg_left this (by positivity)
      _ = κ / 2 := by field_simp
  linarith

/-- **The product `∏ (1 - c/p)` over primes of a residue class is as small as wanted.** -/
theorem exists_prod_lt (ha : IsUnit a) {c ε : ℝ} (hc : 0 < c) (hε : 0 < ε) :
    ∃ S : Finset ℕ, (∀ p ∈ S, p.Prime ∧ (p : ZMod q) = a) ∧
      exp (-(c * ∑ p ∈ S, (p : ℝ)⁻¹)) < ε := by
  have h := (not_summable_iff_tendsto_nat_atTop_of_nonneg (recip_nonneg a)).1 (not_summable_recip ha)
  obtain ⟨n, hn⟩ := (h.eventually_gt_atTop (-log ε / c)).exists
  refine ⟨(Finset.range n).filter fun p => p.Prime ∧ (p : ZMod q) = a,
    fun p hp => (Finset.mem_filter.1 hp).2, ?_⟩
  rw [Finset.sum_filter]
  rw [div_lt_iff₀ hc] at hn
  refine (exp_lt_exp.2 ?_).trans_eq (exp_log hε)
  have : ∑ i ∈ Finset.range n, recip a i =
    ∑ p ∈ Finset.range n, if p.Prime ∧ (p : ZMod q) = a then (p : ℝ)⁻¹ else 0 := rfl
  rw [← this]
  linarith

end BostConnes
