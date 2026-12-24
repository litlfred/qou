import MathlibExt.JacobiTripleProduct

/-!
# Finite Rothe, Pochhammer stabilisation and the formal Jacobi triple product
(`thm:mtower-jacobi-triple-product-rothe`)

One statement bundling the three items of the theorem, each already proved in
`MathlibExt.JacobiTripleProduct` over an arbitrary commutative ring `R`:

1. the symmetric and asymmetric finite bilateral Rothe identities in `R[x, x⁻¹]`
   (`bilateral_rothe_laurent`, `bilateral_rothe_gw_laurent`);
2. `p^{N-|r-N|+1} ∣ [2N, r]_p (p;p)_N - 1` for `r ≤ 2N`, stated for every `p` in every
   commutative ring, hence in particular for `p = X` in `R[p]`
   (`qBinom_mul_qPochDiag_stabilizes`);
3. the symmetric and asymmetric formal Jacobi triple products in `(R[x, x⁻¹])[[u]]`
   (`formal_jacobi_triple_product_symmetric`, `formal_jacobi_triple_product_gw`), where the
   infinite products are the coefficientwise limits of the finite ones.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/mtower-jacobi-triple-product-rothe.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.MtowerJacobiTripleProductRothe

open Finset MathlibExt.JacobiTripleProduct

/-- **`thm:mtower-jacobi-triple-product-rothe`**, items (1)–(3) over any commutative ring. -/
theorem mtower_jacobi_triple_product_rothe (R : Type*) [CommRing R] :
    (∀ (u : R) (N : ℕ),
      ∏ m ∈ range N,
          ((1 + LaurentPolynomial.C (u ^ (2 * m + 1)) * LaurentPolynomial.T 1) *
            (1 + LaurentPolynomial.C (u ^ (2 * m + 1)) * LaurentPolynomial.T (-1))) =
        ∑ r ∈ range (2 * N + 1),
          LaurentPolynomial.C (u ^ (((r : ℤ) - N).natAbs ^ 2) * qBinom (u ^ 2) (2 * N) r) *
            LaurentPolynomial.T ((r : ℤ) - N)) ∧
    (∀ (p : R) (N : ℕ),
      ∏ m ∈ range N,
          ((1 - LaurentPolynomial.C (p ^ (m + 1)) * LaurentPolynomial.T 1) *
            (1 - LaurentPolynomial.C (p ^ m) * LaurentPolynomial.T (-1))) =
        ∑ r ∈ range (2 * N + 1),
          (-1 : LaurentPolynomial R) ^ (r + N) *
            LaurentPolynomial.C (p ^ triNat r N * qBinom p (2 * N) r) *
            LaurentPolynomial.T ((r : ℤ) - N)) ∧
    (∀ (p : R) (N r : ℕ), r ≤ 2 * N →
      p ^ (N - ((r : ℤ) - N).natAbs + 1) ∣ (qBinom p (2 * N) r * qPochDiag p N - 1)) ∧
    formalEPos R * formalENeg R * formalPochEven R = formalThetaSym R ∧
    formalPochPosGW R * formalPochNegGW R * formalPochDiagGW R = formalThetaGW R :=
  ⟨bilateral_rothe_laurent, bilateral_rothe_gw_laurent,
    fun p N r hr => qBinom_mul_qPochDiag_stabilizes p N r hr,
    formal_jacobi_triple_product_symmetric R, formal_jacobi_triple_product_gw R⟩

end QOU.MassTheory.Backing.MtowerJacobiTripleProductRothe
