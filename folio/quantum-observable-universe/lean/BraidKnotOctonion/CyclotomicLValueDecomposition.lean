import MathlibExt.Polylogarithm
import Mathlib.NumberTheory.GaussSum

/-!
# Cyclotomic Cl_n decomposes into Dirichlet L-values (algebraic period-symbol core)

Compiled formalisation of
`prop:cyclotomic-l-value-decomposition` from
`folio/speculative-open-problems/q-geometric-langlands/cyclotomic-l-value-decomposition.md`.

Scope. The `lean.ref` URI
`qou:QOU.BraidKnot.CyclotomicLValueDecomposition.twisted_char_sum_eq_inv_mul_gaussSum`
points to the finite Gauss-sum core of the decomposition: for a multiplicative character `χ`
and an additive character `ψ` of a finite commutative ring, the twisted character sum
`∑ₐ χ(a) ψ(u a)` equals `χ⁻¹(u) · G(χ, ψ)` for every unit `u`, and vanishes at `u = 0` when
`χ ≠ 1`. Summing this coefficient identity against `m⁻ⁿ` over `m ≥ 1` (the polylogarithm and
Dirichlet series as absolutely convergent series, `n ≥ 2`) is the analytic step of the
narrative proof. It is proved, with the inversion formula
`charPolylog_eq_zeta_add_gauss` and its parity (Clausen) form, in
`QOU.Transcendental.CyclotomicLValueAnalytic`, behind the transcendental boundary
(bean `qou-u7cl`).
`beta_3_from_jonquiere` is only the arithmetic step `(K - 1)(K - 2)/(3K³) = 1/32` at `K = 4`
of the `β(3)` corollary, with period symbol `pi3 : K` (`0` `Real.pi`); the conditional class
`LValueDecomposition` records the remaining chain and is not a proof of it.

References:
- [bloch2000] Bloch, Higher regulators and L-values.
- [zagier1986] Zagier, polylog / L-value identities.
- [lewin1981] Lewin, *Polylogarithms and Associated Functions*.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

open AddChar MulChar in
/-- **Theorem (`prop:cyclotomic-l-value-decomposition`, finite Gauss-sum core).**
For a multiplicative character `χ` and an additive character `ψ` of a finite commutative ring
`F` (for the proposition, `F = ZMod K`, `K` prime, `ψ(x) = ζ_K^x`), with values in a domain:
for every unit `u`, `∑ₐ χ(a) ψ(u a) = χ⁻¹(u) · G(χ, ψ)`; and for `χ ≠ 1` the sum at `u = 0`
vanishes. These are the Fourier coefficients of `a ↦ χ(a)` that the narrative proof sums
against `m⁻ⁿ`. -/
theorem twisted_char_sum_eq_inv_mul_gaussSum {F : Type*} [CommRing F] [Fintype F]
    {R' : Type*} [CommRing R'] [IsDomain R']
    (χ : MulChar F R') (ψ : AddChar F R') :
    (∀ u : Fˣ, ∑ a, χ a * ψ ((u : F) * a) = χ⁻¹ (u : F) * gaussSum χ ψ) ∧
      (χ ≠ 1 → ∑ a, χ a * ψ (0 * a) = 0) := by
  refine ⟨fun u => ?_, fun hχ => ?_⟩
  · have h := gaussSum_mulShift χ ψ u
    have hinv : χ⁻¹ (u : F) * χ (u : F) = 1 := by
      rw [MulChar.inv_apply_eq_inv]
      exact Ring.inverse_mul_cancel _ (IsUnit.map χ u.isUnit)
    rw [← h, ← mul_assoc, hinv, one_mul]
    simp only [gaussSum, mulShift_apply]
  · simp only [zero_mul, AddChar.map_zero_eq_one, mul_one]
    exact MulChar.sum_eq_zero_of_ne_one hχ

/-- **Theorem (`prop:cyclotomic-l-value-decomposition`, `β(3)` arithmetic step only).**
Forwards to `Polylogarithm.beta3_from_jonquiere` over any
characteristic-zero field `K` and period symbol `pi3 : K`. -/
theorem beta_3_from_jonquiere {K : Type*} [Field K] [CharZero K] (pi3 : K) :
    imLi3ZetaPredicted (4 : K) pi3 = beta3 pi3 :=
  Polylogarithm.beta3_from_jonquiere pi3

/-- **Conditional-class wrapper for the full L-value decomposition over `[Field K]`.**
Records the full chain `L(χ₄, 3) = Im Li₃(i) = β(3) = pi3 / 32` with period symbol `pi3 : K`
and Dirichlet series value `lChi4_3 : K`. -/
class LValueDecomposition (K : Type*) [Field K] (pi3 lChi4_3 : K) : Prop where
  /-- Identification of `L(χ₄, 3)` with `β(3) = pi3 / 32`. -/
  full_decomposition : lChi4_3 = beta3 pi3 ∧ beta3 pi3 = pi3 / 32

end QOU.BraidKnot.CyclotomicLValueDecomposition
