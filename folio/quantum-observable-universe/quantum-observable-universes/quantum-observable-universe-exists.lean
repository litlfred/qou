import QOU.Core.Basic
import QOU.Core.CategoricalFoundations
import QOU.Core.QFaithfulObservableUniverseWitness

set_option autoImplicit false


/-!
# QOU.QuantumObservableUniverse.exists_instance — existence of QOU

A QOU structure exists over every commutative ring `R` carrying a generic unit `q`:
constructed explicitly (`0 sorry`, standard 3 axioms only) in
[`QOU/Core/QFaithfulObservableUniverseWitness.lean`](../lean/QOU/Core/QFaithfulObservableUniverseWitness.lean)
via the Lorentzian Cartan–torus ribbon category `CartanCat R u` (`u = q`), with
`q`-faithful balancing twist `θ_V = q • 𝟙_V`, strictly non-symmetric braiding
(`β² ≠ 𝟙`), antisymmetric `q`-volume isomorphism `(β_ V V).hom ≫ det = (-q⁻¹) • det`,
null-cone matrix Frobenius–Hopf substrate `A = End(U) ≅ M₂(R)` equipped with the
symplectic adjugate antipode `S([[a, b], [c, d]]) = [[d, -b], [-c, a]]`, rank-12
universal differential forms `Ω¹(A) = ker μ`, and reduced root-space adjoint
`Ad(A) = R E_{01} ⊕ R E_{10}` with vanishing `Hom_C(𝟙, Ad(A))` and non-trivial `q⁴`
monodromy against `V`.

## The hypotheses are ring conditions, not a field

This statement asked for `[Field k]` and quantified over **every** field until
2026-08-16.  Both halves were wrong, in opposite directions.

*Too strong*, because the field is not load-bearing.  Reading the corpus for
what the cited construction actually needs:

| ingredient | condition | source |
|---|---|---|
| `U_q(sl₂)` Hopf algebra | `q − q⁻¹` invertible in `R` | `prop:q-casimir-exists` |
| `H_n(q)` semisimple | `6 ∈ R^×`, `q` not a root of unity | `descartes-knot-eigenbasis-derivation` (Jimbo) |
| the same, formally | `WenzlGeneric q n` | `PNeqNpEquivalence.WenzlGeneric` |
| the algebra's home | Lusztig integral form over `ℤ[q,q⁻¹]` | `substrate-parameter-limits-and-lusztig` |

Every one is a **unit or genericity condition on a commutative ring**.  None
asks for a field.  Only complete reducibility of *every* `R`-module would, and
`QuantumUniverse` never requires that — its axiom 4 constrains the blocks of
`A`, not the ambient category.

*Too weak*, because `∀ k, [Field k]` is false where no generic `q` exists —
`𝔽₂` has no `q ∉ {0, 1}` at all, so the cited witness cannot be built there.
Quantifying over all fields asserted more than the citation supports while
excluding `ℤ[q,q⁻¹]`, the framework's own ground ring.

The hypotheses below are the honest replacement: narrower than "every field",
broader than "some field".

## Resolution of Prior Structural Obstructions (`qou-6qbv`, `qou-b5w7`)

Note this does **not** follow from `QOU.TrivialWitness` (at `A = 𝟙` the
augmentation ideal vanishes), nor from `ModuleCat R`
(`QOU.WitnessObstruction.no_qou_on_moduleCat`), nor from `QOU.Z2Witness`
(`Rep_R(ℤ/2)` has `β² = 𝟙` and `θ = 𝟙`, blind to `q`), nor from infinite-rank
`O_q(SU(2))` (snake dualizability forces `A` finite). Placing `A = End(U) ≅ M₂(R)`
on the null-cone doublet `U = R_{(1,1)} ⊕ R_{(-1,-1)}` in `CartanCat R u` while
placing `V = R_{(1,0)} ⊕ R_{(-1,0)}` on the spin-`1/2` weight axis resolves
`EndVAntipodeObstruction` (`S² = 𝟙` holds identically via the symplectic adjugate)
while preserving `θ_V = q • 𝟙_V`, `β_{V,V}² ≠ 𝟙`, and `q⁴ ≠ 1` mutual monodromy
between `V` and `Ad(A)`.

LaTeX: `\label{prop:quantum-observable-universe-exists}`

## References

- [leitner2026] §2-quantum-observable-universes/quantum-observable-universe-exists
- [joyal1993] Joyal & Street, Braided tensor categories, Adv. Math. 102 (1993)
- [kassel1995] Quantum Groups (Springer GTM 155), §IX (quantum SU(2))
- [wenzl1988] https://doi.org/10.1007/BF01404457
-/

namespace QOU

universe w

/-- **Existence of a quantum observable universe over a commutative ring.**

    `R` is a commutative ring carrying a substrate parameter `q` with named
    inverse `qinv`, subject to the three conditions the cited construction
    needs: `q − qinv` invertible (for the `q`-Casimir), `6` invertible and `q`
    Wenzl-generic at every rank (for semisimplicity of `H_n(q)` via Jimbo).

    `hgeneric` is `∀ n, WenzlGeneric q n` written out — that definition
    (`PNeqNpEquivalence.WenzlGeneric`, `∀ k, 2 ≤ k → k ≤ n → q ^ k ≠ 1`) is
    already stated over a generic monoid, so it applies to `R` unchanged.

    Proved sorry-free in `QOU.QFaithfulWitness.nonempty_qFaithfulQOU`
    (`QOU/Core/QFaithfulObservableUniverseWitness.lean`); `#print axioms`
    reports only `[propext, Classical.choice, Quot.sound]`. -/

-- Ref: [kassel1995] Quantum Groups (Springer GTM 155), §IX (quantum SU(2))
-- Ref: [joyal1993] Joyal & Street, Braided tensor categories, Adv. Math. 102 (1993), Theorem 3.3
-- Ref: [wenzl1988] https://doi.org/10.1007/BF01404457
theorem QuantumObservableUniverse.exists_instance
    (R : Type w) [CommRing R] [IsNoetherianRing R] (q qinv : R)
    (hq : q * qinv = 1)
    (hcasimir : IsUnit (q - qinv))
    (hsix : IsUnit (6 : R))
    (hgeneric : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) :
    Nonempty (QuantumObservableUniverse.{w + 1, w, w} R) :=
  QOU.QFaithfulWitness.nonempty_qFaithfulQOU R q qinv hq hcasimir hsix hgeneric

end QOU
