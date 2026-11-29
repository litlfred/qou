import Mathlib.NumberTheory.BernoulliPolynomials
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Algebra.InfiniteSum.Basic

/-!
# General Jonquière Tate-rationality at every depth and root

Compiled formalisation of
`prop:jonquiere-cyclotomic-tate-rationality`.
Sibling docstub at
`braids-and-knots/jonquiere-cyclotomic-tate-rationality.lean`.
-/

namespace QOU.BraidKnot.JonquiereCyclotomicTateRationality

open Complex Real

/-- The polylogarithm on the unit circle, `Li_n(z) = Σ_{m ≥ 1} z^m / mⁿ`. -/
noncomputable def polylogSeries (n : ℕ) (z : ℂ) : ℂ :=
  ∑' m : ℕ, z ^ (m + 1) / ((m : ℂ) + 1) ^ n

/-- **Proposition (`prop:jonquiere-cyclotomic-tate-rationality`).**
    For `n ≥ 2`, `K ≥ 2` and `ζ_K = e^{2πi/K}`,
    `Li_n(ζ_K) - (-1)^{n-1} Li_n(ζ_K⁻¹) = -((2πi)ⁿ / n!) · B_n(1/K)`.
    Stated, not yet proved: it is Jonquière's inversion formula at `x = 1/K`,
    i.e. the Fourier series of the Bernoulli polynomial `B_n`. -/
theorem jonquiere_tate_rationality
    (n K : ℕ) (_hn : 2 ≤ n) (_hK : 2 ≤ K) :
    polylogSeries n (exp (2 * π * I / K)) -
        (-1) ^ (n - 1) * polylogSeries n (exp (2 * π * I / K))⁻¹ =
      -((2 * π * I) ^ n / (n.factorial : ℂ)) *
        Polynomial.aeval (1 / (K : ℂ)) (Polynomial.bernoulli n) := by
  -- Ref: [lewin1981] Lewin, Polylogarithms and Associated Functions, §7.2 (Jonquière inversion)
  sorry

end QOU.BraidKnot.JonquiereCyclotomicTateRationality
