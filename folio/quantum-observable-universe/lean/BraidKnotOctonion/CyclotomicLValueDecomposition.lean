import MathlibExt.Polylogarithm

/-!
# Cyclotomic Cl_n decomposes into Dirichlet L-values (algebraic period-symbol core)

Compiled formalisation of
`prop:cyclotomic-l-value-decomposition` from
`folio/quantum-observable-universe/q-geometric-langlands/cyclotomic-l-value-decomposition.md`.

The `lean.ref` URI `qou:QOU.BraidKnot.CyclotomicLValueDecomposition.beta_3_from_jonquiere`
points to `beta_3_from_jonquiere`, proved over any characteristic-zero field `K`
with period symbol `pi3 : K` (`0` `Real.pi`), together with the conditional class
`LValueDecomposition` over `[Field K]`.

References:
- [bloch2000] Bloch, Higher regulators and L-values.
- [zagier1986] Zagier, polylog / L-value identities.
- [lewin1981] Lewin, *Polylogarithms and Associated Functions*.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open QOU.Infra.Polylogarithm

/-- **Theorem (`prop:cyclotomic-l-value-decomposition`, arithmetic core).**
Forwards to `QOU.Infra.Polylogarithm.beta3_from_jonquiere` over any
characteristic-zero field `K` and period symbol `pi3 : K`. -/
theorem beta_3_from_jonquiere {K : Type*} [Field K] [CharZero K] (pi3 : K) :
    imLi3ZetaPredicted (4 : K) pi3 = beta3 pi3 :=
  QOU.Infra.Polylogarithm.beta3_from_jonquiere pi3

/-- **Conditional-class wrapper for the full L-value decomposition over `[Field K]`.**
Records the full chain `L(χ₄, 3) = Im Li₃(i) = β(3) = pi3 / 32` with period symbol `pi3 : K`
and Dirichlet series value `lChi4_3 : K`. -/
class LValueDecomposition (K : Type*) [Field K] (pi3 lChi4_3 : K) : Prop where
  /-- Identification of `L(χ₄, 3)` with `β(3) = pi3 / 32`. -/
  full_decomposition : lChi4_3 = beta3 pi3 ∧ beta3 pi3 = pi3 / 32

end QOU.BraidKnot.CyclotomicLValueDecomposition
