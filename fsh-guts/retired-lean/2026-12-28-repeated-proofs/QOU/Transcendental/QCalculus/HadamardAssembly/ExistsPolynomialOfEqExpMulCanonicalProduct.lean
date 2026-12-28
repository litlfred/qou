import QOU.Transcendental.QCalculus.HadamardAssembly.NormExpLeOfEqExpMulCanonicalProduct
import QOU.Transcendental.QCalculus.HadamardMinimumModulus.SummableSqRpowNeg
import QOU.Transcendental.QCalculus.HadamardQuotient

/-!
# `HadamardAssembly`, step 5 of 7: `exists_polynomial_of_eq_exp_mul_canonicalProduct`

Split from `QOU.Transcendental.QCalculus.HadamardAssembly` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_polynomial_of_eq_exp_mul_canonicalProduct
-/

open Filter Topology Set Function
namespace QOU.Mathlib.HadamardAssembly
open HadamardFactorization
open QOU.Mathlib.HadamardMinimumModulus (minModConst two_le_minModConst
  exp_neg_le_norm_weierstrassFactor_div growthD growthD_nonneg exponent_le_growthD
  add_rpow_le_two_rpow_mul)
section General
variable {ι : Type*} {a : ι → ℂ}

/-- **The Hadamard degree bound**, countable (possibly finite or empty) index type. -/
theorem exists_polynomial_of_eq_exp_mul_canonicalProduct [Countable ι] {f g : ℂ → ℂ}
    {ρ : ℝ} (hρ : 0 ≤ ρ) (hf : IsEntireOfOrderLE f ρ) (hg : Differentiable ℂ g)
    (ha : ∀ i, a i ≠ 0) (hs : ∀ σ, ρ < σ → Summable (fun i => ‖a i‖ ^ (-σ)))
    (hfac : ∀ z, f z = Complex.exp (g z) * ∏' i, weierstrassFactor ⌊ρ⌋₊ (z / a i)) :
    ∃ Q : Polynomial ℂ, Q.natDegree ≤ ⌊ρ⌋₊ ∧ ∀ z, g z = Q.eval z := by
  obtain ⟨_, A, C, hC, hbound⟩ := hf
  set p := ⌊ρ⌋₊ with hp
  have hpρ : (p : ℝ) ≤ ρ := Nat.floor_le hρ
  have hρp : ρ < (p : ℝ) + 1 := Nat.lt_floor_add_one ρ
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
end General
end QOU.Mathlib.HadamardAssembly
