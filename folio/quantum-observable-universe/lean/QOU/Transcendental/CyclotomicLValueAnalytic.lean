import QOU.Transcendental.CyclotomicLValueAnalytic.LChi4ThreeConvergesTo

/-!
# Cyclotomic L-value decomposition: the analytic step

The algebraic core of `prop:cyclotomic-l-value-decomposition` (the twisted Gauss-sum
identity and the conditional class `LValueDecomposition`) is in
`BraidKnotOctonion.CyclotomicLValueDecomposition`. This file holds the analytic step, which
uses absolutely convergent series over `ℂ` and so sits behind the transcendental boundary.

For `K` prime: `sum_char_mul_charPolylog` (`Σ_a χ(a) Li_n(ψ(a)) = G(χ, ψ) L(χ⁻¹, n)`), the
parity split (`sum_char_mul_im_eq_zero_of_even`, `sum_char_mul_re_eq_zero_of_odd`), and the two
Clausen forms (`sum_char_mul_re_of_even`, `sum_char_mul_im_of_odd`). For primitive `ψ` it proves
the inversion: `sum_charPolylog` (`Σ_a Li_n(ψ(a)) = K^{1-n} ζ(n)`), the trivial-character term
`sum_one_mul_charPolylog` (`(K^{1-n} − 1) ζ(n)`), character orthogonality
`charPolylog_eq_sum_characters`, and the explicit formula `charPolylog_eq_zeta_add_gauss`
(the block's `lean.ref`):
`(K − 1) Li_n(ψ(b)) = (K^{1-n} − 1) ζ(n) + Σ_{χ ≠ 1} χ(b⁻¹) G(χ, ψ) L(χ⁻¹, n)` for each unit `b`.
Its parity-restricted (Clausen) form is `charPolylog_add_neg_eq_even` (real part: only even `χ`
and the `ζ(n)` term) and `charPolylog_sub_neg_eq_odd` (imaginary part: only odd `χ`), with
`charPolylog_add_neg_eq_re` identifying the two left sides as `2 Re` and `2i Im`.
Over `ℝ`, `LValueDecomposition` has the instance `lValueDecomposition_real`, with `pi3 = π³`
and `lChi4_3 = ∑' n, χ₄(n)/n³`, from Euler's `β(3) = π³/32`
(`DirichletL.beta3IsLChi4_3_holds`, Mathlib's Bernoulli Fourier series).

References:
- [bloch2000] Bloch, Higher regulators and L-values.
- [zagier1986] Zagier, polylog / L-value identities.
- [lewin1981] Lewin, *Polylogarithms and Associated Functions*.

The statements sit one per module under `QOU.Transcendental.CyclotomicLValueAnalytic.*`, in
dependency order. This module imports the whole chain and holds the instance over `ℝ`.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

/-- **`L(χ₄, 3) = β(3) = π³/32` over `ℝ`.** The conditional class `LValueDecomposition` holds
at `pi3 = π³` with `lChi4_3 = lChi4Three`, the Dirichlet series `Σ χ₄(n)/n³`: the series sums
to `π³/32` by Euler's evaluation (`DirichletL.beta3IsLChi4_3_holds`), and `β(3) = pi3/32` is the
definition of `beta3`. -/
instance lValueDecomposition_real : LValueDecomposition ℝ (Real.pi ^ 3) lChi4Three where
  full_decomposition := ⟨DirichletL.beta3IsLChi4_3_holds.tsum_eq, rfl⟩

end QOU.BraidKnot.CyclotomicLValueDecomposition
