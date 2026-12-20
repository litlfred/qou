import QOU.Transcendental.QCalculus.HadamardMinimumModulus.NormExpLeOfEqExpMulCanonicalProduct

/-!
# `HadamardMinimumModulus`, step 14 of 15: `exists_polynomial_of_eq_exp_mul_canonicalProduct`

Split from `QOU.Transcendental.QCalculus.HadamardMinimumModulus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_polynomial_of_eq_exp_mul_canonicalProduct
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

/-- **The Hadamard degree bound (the step `qou-n4pv` / `qou-kp89` was missing).**
Let `0 ≤ ρ`, `p = ⌊ρ⌋₊`, `a : ℕ → ℂ` nonzero with `∑ ‖aₙ‖^{-σ} < ∞` for every `σ > ρ`, and
`P(z) = ∏' n, Eₚ(z/aₙ)`. If `f` is entire of order `≤ ρ` and `f = exp(g) · P` with `g`
entire, then `g` is a polynomial of degree `≤ ⌊ρ⌋₊` (equivalently `≤ ρ`).

Nothing is assumed about the zeros of `f` beyond the factorisation itself, and no lower
bound on `‖P‖` or `Re g` is assumed. -/
theorem exists_polynomial_of_eq_exp_mul_canonicalProduct {f g : ℂ → ℂ} {a : ℕ → ℂ} {ρ : ℝ}
    (hρ : 0 ≤ ρ) (hf : IsEntireOfOrderLE f ρ) (hg : Differentiable ℂ g) (ha : ∀ n, a n ≠ 0)
    (hs : ∀ σ, ρ < σ → Summable (fun n => ‖a n‖ ^ (-σ)))
    (hfac : ∀ z, f z = Complex.exp (g z) * ∏' n, weierstrassFactor ⌊ρ⌋₊ (z / a n)) :
    ∃ Q : Polynomial ℂ, Q.natDegree ≤ ⌊ρ⌋₊ ∧ ∀ z, g z = Q.eval z := by
  obtain ⟨_, A, C, hC, hbound⟩ := hf
  set p := ⌊ρ⌋₊ with hp
  have hpρ : (p : ℝ) ≤ ρ := Nat.floor_le hρ
  have hρp : ρ < (p : ℝ) + 1 := Nat.lt_floor_add_one ρ
  -- for every `τ > ρ`, `g` is a polynomial of degree `≤ τ`
  have key : ∀ τ, ρ < τ → ∃ Q : Polynomial ℂ, (Q.natDegree : ℝ) ≤ τ ∧ ∀ z, g z = Q.eval z := by
    intro τ hτ
    set σ := min (ρ + (τ - ρ) / 2) ((p : ℝ) + 1) with hσ
    have hσρ : ρ < σ := lt_min (by linarith) hρp
    have hστ : σ < τ := lt_of_le_of_lt (min_le_left _ _) (by linarith)
    have hσp : σ ≤ (p : ℝ) + 1 := min_le_right _ _
    have hσ0 : 0 < σ := lt_of_le_of_lt hρ hσρ
    obtain ⟨A', C', hA', hC', hb⟩ := norm_exp_le_of_eq_exp_mul_canonicalProduct p hg ha hσ0
      (le_trans hpρ hσρ.le) hσp (hs σ hσρ) hτ.le hστ hC hbound hfac
    have hτ0 : 0 ≤ τ := by linarith
    obtain ⟨K, hK⟩ := HadamardZeroFree.exists_norm_le_of_norm_exp_le hg hτ0 hC' hA' hb
    exact HadamardZeroFree.exists_polynomial_of_norm_le hg hτ0 hK
  obtain ⟨Q, -, hQ⟩ := key (ρ + 1) (by linarith)
  refine ⟨Q, ?_, hQ⟩
  have hdeg : (Q.natDegree : ℝ) ≤ ρ := by
    refine le_of_forall_gt_imp_ge_of_dense fun τ hτ => ?_
    obtain ⟨Q', hQ'deg, hQ'⟩ := key τ hτ
    have heq : Q' = Q := Polynomial.funext fun z => by rw [← hQ' z, hQ z]
    rw [← heq]; exact hQ'deg
  exact Nat.le_floor hdeg

end QOU.Mathlib.HadamardMinimumModulus
