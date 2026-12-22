import QOU.Transcendental.CyclotomicLValueAnalytic.CharPolylogAddNegEqRe

/-!
# Cyclotomic L-value decomposition, analytic step: `lChi4Three_convergesTo`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

/-- `L(χ₄, 3) = Σ_{n ≥ 1} χ₄(n)/n³` over `ℝ` (the `n = 0` term is `0/0 = 0`). -/
noncomputable def lChi4Three : ℝ := ∑' n : ℕ, DirichletL.chi4 n / (n : ℝ) ^ 3

/-- `L(χ₄, 3)` is a located cut (Coev route (a), owner ruling 2026-11-30): the partial sums
converge at the explicit rate `2/(N+1)`. -/
theorem lChi4Three_convergesTo :
    QOU.Core.CutLimit.ConvergesTo
      (fun N => ∑ k ∈ Finset.range N, DirichletL.chi4 (k + 1) / ((k + 1 : ℕ) : ℝ) ^ 3)
      lChi4Three := by
  have hb : ∀ k : ℕ, |DirichletL.chi4 (k + 1) / ((k + 1 : ℕ) : ℝ) ^ 3|
      ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
    intro k
    have hk : (1 : ℝ) ≤ ((k + 1 : ℕ) : ℝ) := by exact_mod_cast Nat.succ_le_succ (Nat.zero_le k)
    rw [abs_div, abs_pow, Nat.abs_cast]
    calc |DirichletL.chi4 (k + 1)| / ((k + 1 : ℕ) : ℝ) ^ 3 ≤ 1 / ((k + 1 : ℕ) : ℝ) ^ 3 :=
          div_le_div_of_nonneg_right (by unfold DirichletL.chi4; split_ifs <;> norm_num :
            |DirichletL.chi4 (k + 1)| ≤ 1) (by positivity)
      _ ≤ 1 / ((k + 1 : ℕ) : ℝ) ^ 2 :=
          one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ hk (by norm_num))
      _ = 1 / ((k : ℝ) + 1) ^ 2 := by push_cast; ring
  have hs : Summable fun n : ℕ => DirichletL.chi4 n / (n : ℝ) ^ 3 :=
    DirichletL.beta3IsLChi4_3_holds.summable
  have hshift : lChi4Three = ∑' k : ℕ, DirichletL.chi4 (k + 1) / ((k + 1 : ℕ) : ℝ) ^ 3 := by
    unfold lChi4Three
    rw [hs.tsum_eq_zero_add]
    simp
  rw [hshift]
  exact QOU.Transcendental.InvSquareSeriesLocatedCut.convergesTo_tsum_of_abs_le_inv_sq hb

end QOU.BraidKnot.CyclotomicLValueDecomposition
