import QOU.Transcendental.Zeta.HaberlandPairing.HaberlandConstantReEqZero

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
  constant. Archimedean step: T3 petersson_eq_zero_of_periods_zero (an integral identity on `ℍ` obtained by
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

The earlier statements of this file are a chain of modules under
`HaberlandPairing/`, one archimedean statement each (`qou-lean-rules` §7e).
-/

namespace QOU.Transcendental.Zeta.Haberland

open Complex ComplexConjugate MeasureTheory Polynomial PeriodPolynomial

/-- **Zero periods give zero Petersson norm** under Haberland's formula. -/
theorem petersson_eq_zero_of_periods_zero {k : ℕ} [h : HaberlandFormula k] {f : ℂ → ℂ}
    (hf : IsLevelOneCuspForm k f) (h0 : periodPolynomial k f = 0) : petersson k f f = 0 := by
  obtain ⟨c, hc0, hc⟩ := h.identity
  have := hc f f hf hf
  rw [h0, haberlandForm, slashT, slashTinv] at this
  simp only [zero_comp, sub_zero] at this
  have hz : pairing (k - 2) (0 : ℂ[X]) (conjPoly 0) = 0 := by simp [pairing]
  rw [hz] at this
  exact (mul_eq_zero.mp this).resolve_left hc0

end QOU.Transcendental.Zeta.Haberland
