import QOU.Transcendental.MathlibExt.HadamardZeroFree.ExistsNormLeOfNormExpLe
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Algebra.Polynomial.BigOperators
import QOU.Transcendental.MathlibExt.BorelCaratheodory
import QOU.Transcendental.MathlibExt.BorelCaratheodory.NormLeOfReLe
import QOU.Transcendental.MathlibExt.HadamardFactorization
import QOU.Transcendental.MathlibExt.HadamardFactorization.HadamardFactorization

/-!
# `HadamardZeroFree`, step 5 of 5: `exists_polynomial_of_zeroFree`

Split from `QOU.Transcendental.MathlibExt.HadamardZeroFree` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_polynomial_of_zeroFree
-/


open Complex Metric Set Filter Topology
open scoped NNReal ENNReal Real

namespace HadamardZeroFree


/-! ## The zero-free step of Hadamard -/

/-- **Zero-free Hadamard.** A zero-free entire function of order `≤ ρ` (`0 ≤ ρ`) is the
exponential of a polynomial of degree `≤ ρ`. -/
theorem exists_polynomial_of_zeroFree {f : ℂ → ℂ} {ρ : ℝ}
    (hf : HadamardFactorization.IsEntireOfOrderLE f ρ) (hρ : 0 ≤ ρ)
    (hzero : ∀ z, f z ≠ 0) :
    ∃ g : Polynomial ℂ, (g.natDegree : ℝ) ≤ ρ ∧ ∀ z, f z = Complex.exp (g.eval z) := by
  obtain ⟨hd, A, C, hC, hb⟩ := hf
  obtain ⟨h, hhd, hfe⟩ := exists_entire_log hd hzero
  have hA : 0 < A := by
    by_contra hA
    push_neg at hA
    have h1 := mul_nonpos_of_nonpos_of_nonneg hA (Real.exp_pos (C * ‖(0 : ℂ)‖ ^ ρ)).le
    have h2 := norm_pos_iff.mpr (hzero 0)
    linarith [hb 0]
  have hb' : ∀ z, ‖Complex.exp (h z)‖ ≤ A * Real.exp (C * ‖z‖ ^ ρ) := fun z => by
    rw [← hfe z]; exact hb z
  obtain ⟨K, hK⟩ := exists_norm_le_of_norm_exp_le hhd hρ hC hA hb'
  obtain ⟨g, hdeg, hg⟩ := exists_polynomial_of_norm_le hhd hρ hK
  exact ⟨g, hdeg, fun z => by rw [hfe z, hg z]⟩

/-- Non-vacuity: the hypotheses are satisfiable with a nonconstant exponent — `exp` itself,
of order `≤ 1`, is zero-free. -/
example : ∃ g : Polynomial ℂ, (g.natDegree : ℝ) ≤ 1 ∧ ∀ z, Complex.exp z = Complex.exp (g.eval z) :=
  exists_polynomial_of_zeroFree HadamardFactorization.isEntireOfOrderLE_exp
    zero_le_one (fun z => Complex.exp_ne_zero z)


end HadamardZeroFree
