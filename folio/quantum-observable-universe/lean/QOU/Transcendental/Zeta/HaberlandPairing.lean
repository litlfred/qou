import MathlibExt.PeriodPolynomialPairing
import QOU.Core.ConjPoly
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Calculus.FDeriv.Basic

/-!
# Haberland's formula: the Petersson product is a pairing of periods

For a cusp form `f` of weight `k` on `SL₂(ℤ)` put `w = k - 2`. Its period polynomial is

  `r_f(X) = ∫₀^{i∞} f(z) (X - z)^w dz = Σ_n binom(w, n) (-1)^n r_n(f) X^{w-n}`,
  `r_n(f) = ∫₀^∞ f(it) (it)^n i dt`.

Haberland's formula (Haberland 1983; Kohnen–Zagier 1984, §1.4; Paşol–Popa 2013, Thm 4.1)
expresses the Petersson product as the invariant pairing of `MathlibExt.PeriodPolynomialPairing`
applied to periods:

  `c_k · (f, g) = ⟨r_f | (T - T⁻¹), conj r_g⟩`

for a nonzero constant `c_k` depending only on `k` (Kohnen–Zagier normalise it as a rational
multiple of `(2i)^{k-1}`). This is the period side of the duality in
`rem:rh-fibre-functor-polarisation`: the Petersson form, whose positivity is a theorem at each
weight, is written entirely through periods and an `SL₂(ℤ)`-invariant algebraic pairing.

In this file:

* `IsLevelOneCuspForm k f`: holomorphic on the upper half-plane, `f(z+1) = f(z)`,
  `f(-1/z) = z^k f(z)`, and `f(z) = O(e^{-2π Im z})` as `Im z → ∞` (vanishing at the cusp);
* `periodCoeff`, `periodPolynomial`: the integrals above, along the imaginary axis;
* `petersson k f g = ∫_F f(z) conj(g(z)) y^{k-2} dx dy` over the standard fundamental domain
  `F = {|Re z| ≤ 1/2, |z| ≥ 1, Im z > 0}`;
* `petersson_conj_symm`: `(g, f) = conj (f, g)`, proved;
* `HaberlandFormula k` (cited class, §3b-cond): the identity, with one universal nonzero
  constant. Archimedean step: T3 natDegree_periodPolynomial_le (the marker formerly named `HaberlandFormula`, now in the chain) (an integral identity on `ℍ` obtained by
  Stokes' theorem on the fundamental domain);
* `haberland_constant_re_eq_zero`: under the cited class, for even `k`, if some Petersson
  product is nonzero then the constant is purely imaginary. The proof is algebraic: the
  Petersson form is Hermitian and the Haberland form is antisymmetric
  (`PeriodPolynomial.haberlandForm_swap`). This matches the `(2i)^{k-1}` of
  Kohnen–Zagier, `k - 1` odd;
* `petersson_eq_zero_of_periods_zero`: under the cited class, a cusp form with zero period
  polynomial has `(f, f) = 0`. With positivity of the Petersson norm (a theorem of analysis,
  not used here) this is the injectivity half of Eichler–Shimura.

Base ring: `ℂ`, behind the transcendental boundary.

The other archimedean statements of this file are one per module in the `HaberlandPairing/` chain; import `QOU.Transcendental.Zeta.HaberlandPairing.PeterssonEqZeroOfPeriodsZero` for all of them.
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

/-- The standard fundamental domain of `SL₂(ℤ)` in the upper half-plane. -/
def fundamentalDomain : Set ℂ := {z | 0 < z.im ∧ |z.re| ≤ 1 / 2 ∧ 1 ≤ ‖z‖}

/-- The Petersson product `(f, g) = ∫_F f(z) conj(g(z)) y^{k-2} dx dy`. -/
noncomputable def petersson (k : ℕ) (f g : ℂ → ℂ) : ℂ :=
  ∫ z in fundamentalDomain, f z * conj (g z) * ((z.im ^ (k - 2) : ℝ) : ℂ)

/-- **Haberland's formula (cited, not formalised).** There is a nonzero constant `c_k` such
that for all level-one cusp forms `f, g` of weight `k`,
`c_k (f, g) = ⟨r_f | (T - T⁻¹), conj r_g⟩`.
Refs: K. Haberland, *Perioden von Modulformen einer Variabler und Gruppencohomologie I*,
Math. Nachr. 112 (1983) 245–282; W. Kohnen, D. Zagier, *Modular forms with rational periods*,
in *Modular Forms* (Durham 1983), Ellis Horwood (1984) 197–249, §1.4; V. Paşol, A. A. Popa,
*Modular forms and period polynomials*, Proc. London Math. Soc. 107 (2013) 713–743, Thm 4.1.
Archimedean step: T3 `HaberlandFormula`. -/
class HaberlandFormula (k : ℕ) : Prop where
  /-- one universal nonzero constant relates the Petersson product and the Haberland form -/
  identity : ∃ c : ℂ, c ≠ 0 ∧ ∀ f g : ℂ → ℂ, IsLevelOneCuspForm k f → IsLevelOneCuspForm k g →
    c * petersson k f g =
      haberlandForm (k - 2) (periodPolynomial k f) (conjPoly (periodPolynomial k g))

end QOU.Transcendental.Zeta.Haberland
