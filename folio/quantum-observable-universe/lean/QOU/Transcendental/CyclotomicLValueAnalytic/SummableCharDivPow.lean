import BraidKnotOctonion.CyclotomicLValueDecomposition
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Normed.Ring.Finite
import Mathlib.Analysis.Complex.Basic
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
import Mathlib.Analysis.Complex.Polynomial.Basic
import QOU.Transcendental.MathlibExt.DirichletL
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut

/-!
# Cyclotomic L-value decomposition, analytic step: `summable_char_div_pow`

One archimedean statement per module (transcendental per-theorem strangler).
The overview of the analytic step is in `QOU.Transcendental.CyclotomicLValueAnalytic`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

omit [Fact K.Prime] in
/-- Each term is bounded by `1/m^n`, so the series converge absolutely for `n ≥ 2`. -/
theorem summable_char_div_pow (f : ℕ → ℂ) (hf : ∀ m, ‖f m‖ ≤ 1) {n : ℕ} (hn : 2 ≤ n) :
    Summable fun m : ℕ => f m / (m : ℂ) ^ n := by
  apply Summable.of_norm_bounded (g := fun m : ℕ => 1 / (m : ℝ) ^ n)
  · exact Real.summable_one_div_nat_pow.mpr (by omega)
  · intro m
    rw [norm_div, norm_pow, Complex.norm_natCast]
    exact div_le_div_of_nonneg_right (hf m) (by positivity)

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
