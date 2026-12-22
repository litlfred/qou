import QOU.Transcendental.QCalculus.HadamardAssembly.ExistsPolynomialOfEqExpMulCanonicalProduct
import QOU.Transcendental.QCalculus.HadamardMinimumModulus.SummableSqRpowNeg
import QOU.Transcendental.QCalculus.HadamardQuotient

/-!
# `HadamardAssembly`, step 6 of 7: `hadamard_factorization_unconditional_statement`

Split from `QOU.Transcendental.QCalculus.HadamardAssembly` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hadamard_factorization_unconditional_statement
-/

open Filter Topology Set Function
namespace QOU.Mathlib.HadamardAssembly
open HadamardFactorization
open QOU.Mathlib.HadamardMinimumModulus (minModConst two_le_minModConst
  exp_neg_le_norm_weierstrassFactor_div growthD growthD_nonneg exponent_le_growthD
  add_rpow_le_two_rpow_mul)
section General
variable {ι : Type*} {a : ι → ℂ}

end General

/-! ## The assembly -/

open QOU.Mathlib.HadamardQuotient

/-- **Hadamard's factorisation theorem** (the exact field statement of
`HasHadamardFactorization`). -/
theorem hadamard_factorization_unconditional_statement {f : ℂ → ℂ} {ρ : ℝ}
    (hf : IsEntireOfOrderLE f ρ) (hf0 : f 0 ≠ 0) (hρ : 0 ≤ ρ) :
    ∃ (p : ℕ) (g : Polynomial ℂ) (ι : Type) (_ : Countable ι) (a : ι → ℂ),
      (p : ℝ) ≤ ρ ∧
      (g.natDegree : ℝ) ≤ ρ ∧
      (∀ i, a i ≠ 0) ∧
      (∀ i, f (a i) = 0) ∧
      (∀ z, Multipliable (fun i => weierstrassFactor p (z / a i)) ∧
            f z = Complex.exp (g.eval z) * ∏' i, weierstrassFactor p (z / a i)) := by
  obtain ⟨hc, ha, hz, hqd, hq0, hfac⟩ := hadamardQuotient_spec_of_order hf hf0 hρ
  obtain ⟨h, hh, hqh⟩ := HadamardZeroFree.exists_entire_log hqd hq0
  have hs : ∀ σ, ρ < σ → Summable (fun i : zeroIndex f => ‖zeroSeq f i‖ ^ (-σ)) :=
    fun σ hσ => summable_zeroSeq_rpow hf.1
      (ExponentOfConvergence.summable_divisor_mul_rpow_neg hf hf0 hρ hσ)
  have hfac' : ∀ z, f z = Complex.exp (h z) *
      ∏' i, weierstrassFactor ⌊ρ⌋₊ (z / zeroSeq f i) := fun z => by
    rw [(hfac z).2, hqh z]
  obtain ⟨Q, hQdeg, hQ⟩ :=
    exists_polynomial_of_eq_exp_mul_canonicalProduct hρ hf hh ha hs hfac'
  have hQdeg' : (Q.natDegree : ℝ) ≤ ρ :=
    le_trans (by exact_mod_cast hQdeg) (Nat.floor_le hρ)
  refine ⟨⌊ρ⌋₊, Q, zeroIndex f, hc, zeroSeq f, Nat.floor_le hρ, hQdeg', ha, hz, fun z => ?_⟩
  refine ⟨(hfac z).1, ?_⟩
  rw [hfac' z, hQ z]

/-- **Hadamard's factorisation theorem**: the class `HasHadamardFactorization` holds. -/
instance hadamard_factorization_unconditional : HasHadamardFactorization :=
  ⟨fun hf hf0 hρ => hadamard_factorization_unconditional_statement hf hf0 hρ⟩

-- Ref: [leitner2026] standard: Conway, Functions of One Complex Variable I, XI §3 (Hadamard's factorization theorem); Titchmarsh, The Theory of Functions, §8.24

end QOU.Mathlib.HadamardAssembly
