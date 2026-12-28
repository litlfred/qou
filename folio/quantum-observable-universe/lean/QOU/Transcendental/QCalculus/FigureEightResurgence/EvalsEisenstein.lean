import QOU.Transcendental.QCalculus.FigureEightResurgence.SeriesDefs
import QCalculus.FigureEightStokesQSeries
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsAdd
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsMul
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsMonomial
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsGeometric
import QOU.Transcendental.MathlibExt.ConvergentSeries.EvalsTsum

/-!
# The value of the Eisenstein series

One step of the chain in `FigureEightResurgence.lean`.

The Lambert series is an infinite sum of geometric series.

Archimedean step: T3 evals_eisenstein
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open ConvergentSeries Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The value of the Eisenstein series.** The power series `1 − 4 ∑ d(n) qⁿ` sums to `E₁(κ)`. -/
theorem evals_eisenstein {ρ : ℝ} {κ : ℂ} (hρ : 0 ≤ ρ) (h1 : ρ < 1) (hκ : ‖κ‖ ≤ ρ) :
    ∃ M : ℝ, Evals ρ κ (toC (QCalculus.FigureEightStokesQSeries.E1 ℤ)) M (E1 κ) := by
  have inv : ∀ j : ℕ, ∃ p : PowerSeries ℂ, (1 - PowerSeries.X ^ (j + 1)) * p = 1 := fun j =>
    ⟨PowerSeries.invOfUnit (1 - PowerSeries.X ^ (j + 1)) 1, PowerSeries.mul_invOfUnit _ _ (by simp)⟩
  choose p hp using inv
  have co : ∀ j i : ℕ, PowerSeries.coeff i (PowerSeries.C 1 * PowerSeries.X ^ (j + 1) * p j) =
      if i ≠ 0 ∧ j + 1 ∣ i then (1 : ℂ) else 0 := fun j i => by
    have e : p j = PowerSeries.mk fun n => if j + 1 ∣ n then (1 : ℂ) else 0 := by
      refine mul_left_cancel₀ (left_ne_zero_of_mul_eq_one (hp j)) ((hp j).trans ?_)
      symm
      ext n
      rw [sub_mul, one_mul, map_sub, PowerSeries.coeff_X_pow_mul', PowerSeries.coeff_mk, PowerSeries.coeff_one]
      by_cases h : j + 1 ≤ n
      · rw [if_pos h, PowerSeries.coeff_mk, if_neg (by omega : n ≠ 0)]
        simp only [Nat.dvd_sub_iff_left h dvd_rfl, sub_self]
      · rw [if_neg h, sub_zero]
        rcases Nat.eq_zero_or_pos n with rfl | h0
        · simp
        · rw [if_neg (fun hd => h (Nat.le_of_dvd h0 hd)), if_neg h0.ne']
    rw [map_one, one_mul, e, PowerSeries.coeff_X_pow_mul']
    by_cases h : j + 1 ≤ i
    · rw [if_pos h, PowerSeries.coeff_mk]
      have hi : ¬i = 0 := by omega
      simp only [Nat.dvd_sub_iff_left h dvd_rfl, hi, ne_eq, not_false_eq_true, true_and]
    · rw [if_neg h, if_neg]
      rintro ⟨h0, hd⟩
      exact h (Nat.le_of_dvd (Nat.pos_of_ne_zero h0) hd)
  have ht := fun j : ℕ => evals_mul hρ hκ (evals_monomial ρ κ 1 (j + 1)) (evals_geometric hρ h1 hκ j (hp j))
  have T := evals_tsum hρ hκ (p := PowerSeries.mk fun i => if i = 0 then 0 else (i.divisors.card : ℂ)) ht ?_ ?_
  · obtain ⟨M, r⟩ : ∃ M, Evals ρ κ _ M _ :=
      ⟨_, evals_add hρ (evals_monomial ρ κ 1 0) (evals_mul hρ hκ (evals_monomial ρ κ (-4) 0) T)⟩
    refine ⟨M, ?_⟩
    convert r using 1
    · ext i
      simp only [toC, QCalculus.FigureEightStokesQSeries.E1, PowerSeries.coeff_map, PowerSeries.coeff_mk, map_add,
        pow_zero, mul_one, PowerSeries.coeff_C_mul, map_one, PowerSeries.coeff_one]
      split_ifs <;> simp
    · rw [E1]
      simp only [one_mul, pow_zero, mul_one, div_eq_mul_inv, neg_mul, sub_eq_add_neg]
  · simp only [norm_one, one_mul]
    exact ((summable_nat_add_iff 1).2 (summable_geometric_of_lt_one hρ h1)).mul_right _
  · intro i
    simp only [co, PowerSeries.coeff_mk]
    have s := hasSum_sum_of_ne_finset_zero (L := SummationFilter.unconditional ℕ) (f := fun j : ℕ => if i ≠ 0 ∧ j + 1 ∣ i then (1 : ℂ) else 0)
      (s := Finset.range i) fun j hj => if_neg fun ⟨h0, hd⟩ =>
        hj (Finset.mem_range.2 (Nat.lt_of_succ_le (Nat.le_of_dvd (Nat.pos_of_ne_zero h0) hd)))
    convert s using 1
    by_cases h0 : i = 0
    · simp [h0]
    · rw [if_neg h0]
      simp only [ne_eq, h0, not_false_eq_true, true_and]
      rw [Finset.sum_boole]
      congr 1
      refine Finset.card_bij' (fun d _ => d - 1) (fun j _ => j + 1) ?_ ?_ ?_ ?_
      · intro d hd
        have hd' := Nat.mem_divisors.1 hd
        have := Nat.pos_of_dvd_of_pos hd'.1 (Nat.pos_of_ne_zero h0)
        have := Nat.le_of_dvd (Nat.pos_of_ne_zero h0) hd'.1
        refine Finset.mem_filter.2 ⟨Finset.mem_range.2 ?_, ?_⟩
        · change d - 1 < i; omega
        · change d - 1 + 1 ∣ i; rw [Nat.sub_add_cancel (by omega)]; exact hd'.1
      · intro j hj
        exact Nat.mem_divisors.2 ⟨(Finset.mem_filter.1 hj).2, h0⟩
      · intro d hd
        have := Nat.pos_of_dvd_of_pos (Nat.mem_divisors.1 hd).1 (Nat.pos_of_ne_zero h0)
        exact Nat.sub_add_cancel this
      · intro j _
        exact Nat.add_sub_cancel j 1


end QOU.QCalculus.FigureEightResurgence
