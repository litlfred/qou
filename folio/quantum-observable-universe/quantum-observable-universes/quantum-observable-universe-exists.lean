import QOU.Core.Basic
import QOU.Core.CategoricalFoundations
import QOU.Core.QFaithfulObservableUniverseWitness

set_option autoImplicit false


/-!
# QOU.QuantumObservableUniverse.exists_instance — existence of QOU

A QOU structure exists over every commutative Noetherian ring `R` carrying a unit `q`
with `q² ≠ 1`: constructed explicitly (`0 sorry`, standard 3 axioms only) in
[`QOU/Core/QFaithfulObservableUniverseWitness.lean`](../lean/QOU/Core/QFaithfulObservableUniverseWitness.lean)
via the Lorentzian Cartan–torus ribbon category `CartanCat R u` (`u = q`), with
`q`-faithful balancing twist `θ_V = q • 𝟙_V`, strictly non-symmetric braiding
(`β² ≠ 𝟙`), antisymmetric `q`-volume isomorphism `(β_ V V).hom ≫ det = (-q⁻¹) • det`,
null-cone matrix Frobenius–Hopf substrate `A = End(U) ≅ M₂(R)` equipped with the
symplectic adjugate antipode `S([[a, b], [c, d]]) = [[d, -b], [-c, a]]`, rank-12
universal differential forms `Ω¹(A) = ker μ`, and reduced root-space adjoint
`Ad(A) = R E_{01} ⊕ R E_{10}` with vanishing `Hom_C(𝟙, Ad(A))` and monodromy `q^(±4)`
against `V`.

## The hypotheses are ring conditions, not a field

The proof uses that `R` is Noetherian, that `q` is a unit, and that `q² ≠ 1`.  `R` must be Noetherian
because it is the degree-zero quotient of the vacuum algebra, which observability (b) asks to be
Noetherian.  `q² ≠ 1` gives `R ≠ 0` and the chirality of the braiding on `V`.  Neither a field, nor
`6` invertible, nor `q − q⁻¹` invertible is needed, and `q` may be a root of unity of order at least 3.

The hypotheses do not make the Hecke algebra `H_n(q)` semisimple, and the theorem does not claim it.
That needs `R` semisimple and the elements `1 + q² + ⋯ + q^(2(k−1))`, `2 ≤ k ≤ n`, units; it suffices
that `R` is semisimple and the `q^(2k) − 1`, `1 ≤ k ≤ n`, are units
(`QOU.SchurWeyl.SemisimpleCriterion.isSemisimpleRing_hecke_of_isUnit`).

## Resolution of Prior Structural Obstructions (`qou-6qbv`, `qou-b5w7`)

Note this does **not** follow from `QOU.TrivialWitness` (at `A = 𝟙` the
augmentation ideal vanishes), nor from `ModuleCat R`
(`QOU.WitnessObstruction.no_qou_on_moduleCat`), nor from `QOU.Z2Witness`
(`Rep_R(ℤ/2)` has `β² = 𝟙` and `θ = 𝟙`, blind to `q`), nor from infinite-rank
`O_q(SU(2))` (snake dualizability forces `A` finite). Placing `A = End(U) ≅ M₂(R)`
on the null-cone doublet `U = R_{(1,1)} ⊕ R_{(-1,-1)}` in `CartanCat R u` while
placing `V = R_{(1,0)} ⊕ R_{(-1,0)}` on the spin-`1/2` weight axis resolves
`EndVAntipodeObstruction` (`S² = 𝟙` holds identically via the symplectic adjugate)
while preserving `θ_V = q • 𝟙_V`, `β_{V,V}² ≠ 𝟙`, and mutual monodromy
`q^(±4)` between `V` and `Ad(A)`, which is non-trivial when `q⁴ ≠ 1`.

LaTeX: `\label{prop:quantum-observable-universe-exists}`

## References

- [leitner2026] §2-quantum-observable-universes/quantum-observable-universe-exists
- [joyal1993] Joyal & Street, Braided tensor categories, Adv. Math. 102 (1993)
- [kassel1995] Quantum Groups (Springer GTM 155), §IX (quantum SU(2))
-/

namespace QOU

universe w

/-- **Existence of a quantum observable universe over a commutative ring.**  Let `R` be a
    commutative Noetherian ring and `q` a unit of `R` with `q ^ 2 ≠ 1`.  Then there is a quantum
    observable universe over `R` with twist `q` on its fundamental object `V` that is two-strand
    chiral: the transcribed crossing of `V` with itself differs from its inverse (condition 5).

    The model is `QOU.QFaithfulWitness.unitQOU`
    (`QOU/Core/QFaithfulObservableUniverseWitness.lean`). -/

-- Ref: [kassel1995] Quantum Groups (Springer GTM 155), §IX (quantum SU(2))
-- Ref: [joyal1993] Joyal & Street, Braided tensor categories, Adv. Math. 102 (1993), Theorem 3.3
theorem QuantumObservableUniverse.exists_instance
    (R : Type w) [CommRing R] [IsNoetherianRing R] (q : Rˣ) (hq : (q : R) ^ 2 ≠ 1) :
    ∃ Q : QOU.QuantumObservableUniverse.{w + 1, w, w} R,
      Q.twistScalar = (q : R) ∧ Q.TwoStrandChiral :=
  haveI : Nontrivial R := ⟨⟨_, _, hq⟩⟩
  ⟨QOU.QFaithfulWitness.unitQOU R q, rfl, QOU.QFaithfulWitness.unitQOU_twoStrandChiral R q hq⟩

end QOU
