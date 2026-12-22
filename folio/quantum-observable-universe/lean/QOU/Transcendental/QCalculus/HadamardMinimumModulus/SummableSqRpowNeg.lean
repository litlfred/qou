import QOU.Transcendental.QCalculus.HadamardMinimumModulus.ExistsPolynomialOfEqExpMulCanonicalProduct

/-!
# `HadamardMinimumModulus`, step 15 of 15: `summable_sq_rpow_neg`

Split from `QOU.Transcendental.QCalculus.HadamardMinimumModulus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 summable_sq_rpow_neg
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

/-! ## Non-vacuity -/

/-- The zero sequence `aₙ = (n+1)²` has `∑ ‖aₙ‖^{-σ} < ∞` for every `σ ≥ 1`. -/
theorem summable_sq_rpow_neg {σ : ℝ} (hσ : 1 ≤ σ) :
    Summable (fun n : ℕ => ‖(((n : ℂ) + 1) ^ 2)‖ ^ (-σ)) := by
  have hbase : Summable (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2) := by
    have := (summable_nat_add_iff 1).mpr ((Real.summable_one_div_nat_pow (p := 2)).mpr (by norm_num))
    simpa using this
  refine hbase.of_nonneg_of_le (fun n => Real.rpow_nonneg (norm_nonneg _) _) fun n => ?_
  have hn : (1 : ℝ) ≤ (n : ℝ) + 1 := by have := Nat.cast_nonneg (α := ℝ) n; linarith
  have hnorm : ‖(((n : ℂ) + 1) ^ 2)‖ = ((n : ℝ) + 1) ^ 2 := by
    rw [norm_pow]; congr 1
    rw [show ((n : ℂ) + 1) = (((n : ℝ) + 1 : ℝ) : ℂ) by push_cast; ring, Complex.norm_real,
      Real.norm_of_nonneg (by linarith)]
  rw [hnorm]
  have h1 : (1 : ℝ) ≤ ((n : ℝ) + 1) ^ 2 := one_le_pow₀ hn
  calc (((n : ℝ) + 1) ^ 2) ^ (-σ) ≤ (((n : ℝ) + 1) ^ 2) ^ (-1 : ℝ) :=
        Real.rpow_le_rpow_of_exponent_le h1 (by linarith)
    _ = 1 / ((n : ℝ) + 1) ^ 2 := by rw [Real.rpow_neg_one, one_div]

/-- **Non-vacuity of `exists_polynomial_of_eq_exp_mul_canonicalProduct`.** With
`aₙ = (n+1)²`, `ρ = 1`, `g = 0` and `f = P` (Borel's theorem supplies the order bound),
every hypothesis holds, and the theorem returns a polynomial of degree `≤ 1`. -/
example : ∃ Q : Polynomial ℂ, Q.natDegree ≤ ⌊(1 : ℝ)⌋₊ ∧ ∀ z : ℂ, (0 : ℂ) = Q.eval z := by
  have hfl : ⌊(1 : ℝ)⌋₊ = 1 := by simp
  have ha : ∀ n : ℕ, ((n : ℂ) + 1) ^ 2 ≠ 0 := fun n =>
    pow_ne_zero 2 (by exact_mod_cast Nat.succ_ne_zero n)
  have hP : IsEntireOfOrderLE
      (fun z => ∏' n : ℕ, weierstrassFactor 1 (z / ((n : ℂ) + 1) ^ 2)) 1 :=
    isEntireOfOrderLE_canonicalProduct (a := fun n : ℕ => ((n : ℂ) + 1) ^ 2) 1 ha one_pos
      (by norm_num) (by norm_num) (summable_sq_rpow_neg le_rfl)
  exact exists_polynomial_of_eq_exp_mul_canonicalProduct (g := fun _ => 0) zero_le_one hP
    (differentiable_const _) ha (fun σ hσ => summable_sq_rpow_neg hσ.le)
    (fun z => by simp [hfl])

end QOU.Mathlib.HadamardMinimumModulus
