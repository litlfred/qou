import QOU.Core.GroupAlgebraObservableUniverse
import CompactQuantumMetrics.WeightModelNoether

set_option autoImplicit false

/-!
# QOU.QuantumObservableUniverse.exists_model — existence of quantum observable universes

Over every commutative Noetherian ring `R` with a unit `q` such that `q² ≠ 1` there is a quantum
observable universe in the sense of `QOU.Core.FunctorialModels.QOUModel`, with an invariant Haar
integral and with twist `q` on the fundamental object.  It is constructed in
[`QOU/Core/GroupAlgebraObservableUniverse.lean`](../../quantum-observable-universe/lean/QOU/Core/GroupAlgebraObservableUniverse.lean):
the category consists of weight-graded finite free modules with an action of the dihedral group `G` of
order `2p`, and the Hopf–Haar object is the group algebra `R[G]` with conjugation.

`R` must be Noetherian because it is the degree-zero quotient of the vacuum algebra, which
axiom N0 asks to be Noetherian.  This also gives the prime `p` that is not a zero divisor.
The condition `q² ≠ 1` gives `R ≠ 0` and the chirality of the braiding on the fundamental object; `q`
may be a root of unity of order at least 3.

LaTeX: `\label{prop:weight-model}`

## References

- [leitner2026] §2-quantum-observable-universes/weight-model
- [joyal1993] Joyal & Street, Braided tensor categories, Adv. Math. 102 (1993)
- [kassel1995] Quantum Groups (Springer GTM 155)

The adjoint fields of `QOUModel` ask for a reduced part of the aether with no invariant state. Axiom
N1 of the paper asks this of the fundamental strand instead, and the doublet of this model fails it,
so the model is the example of what N1 rules out. That N0 and N2 hold for the doublet and N1 fails is
`QOU.GroupAlgebraObservableUniverse.exists_weight_model`.
-/

namespace QOU

open QOU.Core.FunctorialModels

universe w

/-- **Existence of a quantum observable universe over a commutative ring.**  Let `R` be a commutative
    Noetherian ring and `q` a unit of `R` with `q ^ 2 ≠ 1`.  Then there is a quantum observable
    universe over `R` with twist `q` on its fundamental object.  Its Hopf–Haar object is a finite
    truncation of itself on which the left and right traces agree, and the causal axioms hold on every
    causal prefix lattice. -/

-- Ref: [kassel1995] Quantum Groups (Springer GTM 155)
-- Ref: [joyal1993] Joyal & Street, Braided tensor categories, Adv. Math. 102 (1993), Theorem 3.3
theorem QuantumObservableUniverse.exists_model
    (R : Type w) [CommRing R] [IsNoetherianRing R] (q : Rˣ) (hq : (q : R) ^ 2 ≠ 1) :
    ∃ M : QOUModel.{w + 1, w, w + 1, w, w} R, M.twistScalar = (q : R) ∧
      Nonempty (PeterWeylFrobeniusTruncation M.transcribedHopfHaar) ∧
      ∀ (α : Type) [DistribLattice α] [OrderBot α],
        Nonempty (QUModel.CausalChirality.{w + 1, w, w + 1, w, w, 0, w} M.toQUModel α) :=
  QOU.GroupAlgebraObservableUniverse.exists_qouModel R q hq

end QOU
