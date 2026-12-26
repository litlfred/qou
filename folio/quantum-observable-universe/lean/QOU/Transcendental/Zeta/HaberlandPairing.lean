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

  `6 (-2i)^{k-1} · (f, g) = ⟨r_f | (T - T⁻¹), conj r_g⟩`   (`k ≥ 1`).

It is proved here (`haberland_formula`). This is the period side of the duality in
`rem:rh-fibre-functor-polarisation`: the Petersson form, whose positivity is a theorem at each
weight, is written entirely through periods and an `SL₂(ℤ)`-invariant algebraic pairing.

In this file:

* `IsLevelOneCuspForm k f`: holomorphic on the upper half-plane, `f(z+1) = f(z)`,
  `f(-1/z) = z^k f(z)`, and `f(z) = O(e^{-2π Im z})` as `Im z → ∞` (vanishing at the cusp);
* `periodCoeff`, `periodPolynomial`: the integrals above, along the imaginary axis;
* `petersson k f g = ∫_F f(z) conj(g(z)) y^{k-2} dx dy` over the standard fundamental domain
  `F = {|Re z| ≤ 1/2, |z| ≥ 1, Im z > 0}`;
* `petersson_conj_symm`: `(g, f) = conj (f, g)`, proved;
* `haberland_formula`: the identity, for every weight `k ≥ 1`. The Eichler integral
  `E_f(z) = ∫_z^{i∞} f(τ)(X - τ)^w dτ` satisfies `E_f(z + 1) = E_f(z) | T⁻¹` and
  `E_f(-1/z) | S = E_f(z) - r_f`. Green's formula above the unit circle (`UpperPrimitive.green`)
  turns the Petersson product into an integral along the arc `|z| = 1`; the two vertical sides
  cancel by the first relation. The reflection `z ↦ -1/z` of the arc and the second relation leave
  only the period polynomial of `f`, and the fundamental theorem of calculus gives a pairing with
  `E_g` at the elliptic point `ρ`. The rest is algebra
  (`PeriodPolynomial.six_mul_pairing_sub`);
* `haberland_constant_re_eq_zero`: any constant relating the two sides is purely imaginary in
  even weight as soon as one Petersson product is nonzero. The proof is algebraic: the
  Petersson form is Hermitian and the Haberland form is antisymmetric
  (`PeriodPolynomial.haberlandForm_swap`);
* `petersson_eq_zero_of_periods_zero` and `eq_zero_of_periodPolynomial_eq_zero`: a cusp form
  with zero period polynomial has `(f, f) = 0`, and therefore vanishes on the upper half-plane,
  because the Petersson product is definite (`eq_zero_of_petersson_self`). This is the
  injectivity half of Eichler–Shimura.

Refs: K. Haberland, *Perioden von Modulformen einer Variabler und Gruppencohomologie I*,
Math. Nachr. 112 (1983) 245–282; W. Kohnen, D. Zagier, *Modular forms with rational periods*,
in *Modular Forms* (Durham 1983), Ellis Horwood (1984) 197–249, §1.4; V. Paşol, A. A. Popa,
*Modular forms and period polynomials*, Proc. London Math. Soc. 107 (2013) 713–743, Thm 4.1.

Base ring: `ℂ`, behind the transcendental boundary.

The other archimedean statements of this file are one per module in the `HaberlandPairing/` chain; import
`QOU.Transcendental.Zeta.HaberlandPairing.EqZeroOfPeriodPolynomialEqZero` for the main results.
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

end QOU.Transcendental.Zeta.Haberland
