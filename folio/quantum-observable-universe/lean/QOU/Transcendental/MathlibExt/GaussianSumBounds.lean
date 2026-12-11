import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SumIntegralComparisons

/-
  DISCRETE GAUSSIAN SUMS AGAINST THE GAUSSIAN INTEGRAL, BOTH WAYS.

  For `a > 0` the half-line sum of `e^{−a m²}` is within one term of the
  half-line integral `∫_0^∞ e^{−a x²} dx = ½√(π/a)`:

      Σ_{i<n} e^{−a (i+1)²}            ≤  ½√(π/a)                         (above)
      Σ_{m<n+1} e^{−a m²}              ≥  ½√(π/a) − e^{−a (n+1)²}/(a (n+1)) (below)

  The first is the right Riemann sum of an antitone function; the second the
  left Riemann sum, plus the tail `∫_T^∞ e^{−a x²} ≤ ∫_T^∞ e^{−a T x} = e^{−aT²}/(aT)`.

  These are the Gaussian-window steps of a Laplace evaluation, with no `ε–δ`:
  every bound is a closed form in `a` and `n`.

  Archimedean (ℝ, Lebesgue integral).  Lives under `QOU/Transcendental/`.

Archimedean step: T2 antitoneOn_exp_neg_mul_sq

The other archimedean statements of this file are one per module in the `GaussianSumBounds/` chain; import `QOU.Transcendental.MathlibExt.GaussianSumBounds.HalfSqrtSubTailLeSumExpNegMulSq` for all of them.
-/

namespace MathlibExt
open Real MeasureTheory Set

/-- `x ↦ e^{−a x²}` is antitone on `[0, ∞)` for `a ≥ 0`. -/
theorem antitoneOn_exp_neg_mul_sq {a : ℝ} (ha : 0 ≤ a) (s : Set ℝ) (hs : s ⊆ Ici 0) :
    AntitoneOn (fun x : ℝ => Real.exp (-a * x ^ 2)) s := by
  intro x hx y hy hxy
  have hx0 : 0 ≤ x := hs hx
  apply Real.exp_le_exp.mpr
  have : x ^ 2 ≤ y ^ 2 := by nlinarith
  nlinarith

end MathlibExt
