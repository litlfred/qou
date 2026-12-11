import MathlibExt.PeriodPolynomialPairing
import QOU.Core.ConjPoly
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Calculus.FDeriv.Basic

/-!
# `natDegree_periodPolynomial_le`

One link of `QOU.Transcendental.Zeta.HaberlandPairing`:
Haberland's formula: the Petersson product is a pairing of periods.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 natDegree_periodPolynomial_le
-/

namespace QOU.Transcendental.Zeta.Haberland

open Complex ComplexConjugate MeasureTheory Polynomial PeriodPolynomial

/-- **Level-one cusp forms of weight `k`**, stated directly on `ℂ → ℂ`. -/
def IsLevelOneCuspForm (k : ℕ) (f : ℂ → ℂ) : Prop :=
  DifferentiableOn ℂ f {z | 0 < z.im} ∧
  (∀ z : ℂ, 0 < z.im → f (z + 1) = f z) ∧
  (∀ z : ℂ, 0 < z.im → f (-1 / z) = z ^ k * f z) ∧
  ∃ C : ℝ, ∀ z : ℂ, 1 ≤ z.im → ‖f z‖ ≤ C * Real.exp (-2 * Real.pi * z.im)

/-- The `n`-th period `r_n(f) = ∫₀^{i∞} f(z) zⁿ dz = ∫₀^∞ f(it) (it)ⁿ i dt`. -/
noncomputable def periodCoeff (f : ℂ → ℂ) (n : ℕ) : ℂ :=
  ∫ t in Set.Ioi (0 : ℝ), f (I * t) * (I * t) ^ n * I

/-- The period polynomial `r_f(X) = ∫₀^{i∞} f(z)(X - z)^w dz`, `w = k - 2`. -/
noncomputable def periodPolynomial (k : ℕ) (f : ℂ → ℂ) : ℂ[X] :=
  ∑ n ∈ Finset.range (k - 2 + 1),
    Polynomial.C (((k - 2).choose n : ℂ) * (-1) ^ n * periodCoeff f n) * X ^ (k - 2 - n)

lemma natDegree_periodPolynomial_le (k : ℕ) (f : ℂ → ℂ) :
    (periodPolynomial k f).natDegree ≤ k - 2 := by
  unfold periodPolynomial
  refine natDegree_sum_le_of_forall_le _ _ fun n _ => ?_
  exact (natDegree_C_mul_X_pow_le _ _).trans (Nat.sub_le _ _)

end QOU.Transcendental.Zeta.Haberland
