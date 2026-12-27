import QOU.Core.CategoricalFoundations
import QOU.Core.TrivialWitness
import QOU.Core.GroupAlgebraQuantumUniverse


/-!
# QOU.QuantumUniverse.exists_with_nontrivial — existence of a quantum universe

Trivial witness: R-Mod with A = R (`exists_instance`). Non-trivial witness over every non-zero ring:
G-graded R-modules with A = R[G] in degree 1, G a finite commutative group of order at least two.

LaTeX: `\label{prop:quantum-universe-exists}`

## References

- [leitner2026] §1-quantum-universes/quantum-universe-exists
- [kassel1995] Quantum Groups (Springer GTM 155), §XI
-/

namespace QOU

universe w

/-- **Existence of a quantum universe over a commutative ring `R`.**

    **This was an `axiom` until 2026-08-16.**  The axiom's own docstring named
    the witness — *"a concrete witness (R-Mod or Rep(SU_q(2))) requires
    category/monoidal-category instances not yet provided"* — and that turned
    out to be false: the instances are provided.  `ModuleCat R` with `A = 𝟙`
    discharges every field, so the claim is now a theorem and the axiom is
    retired.

    Built in
    [`QOU/QuantumObservableUniverse/TrivialWitness.lean`](../lean/QOU/QuantumObservableUniverse/TrivialWitness.lean);
    `#print axioms` reports only `propext`, `Classical.choice`, `Quot.sound`.

    Note the hypothesis weakened from `[Field k]` to `[CommRing R]` — the
    witness never needed a field, matching `def:quantum-universe`, which asks
    for an `R`-linear category over a commutative ring.

    This does **not** extend to `QuantumObservableUniverse`: at `A = 𝟙` the
    augmentation ideal vanishes, so `adjoint_nontrivial` fails.  QOU existence
    is a separate theorem, `QuantumObservableUniverse.exists_instance`, proved
    from a `q`-faithful witness. -/
-- Ref: [leitner2026] §1-quantum-universes/quantum-universe-exists
theorem QuantumUniverse.exists_instance (R : Type w) [CommRing R] :
    Nonempty (QuantumUniverse.{w + 1, w, w} R) :=
  QOU.TrivialWitness.nonempty_quantumUniverse R

open CategoryTheory MonoidalCategory Core.FunctorialModels GroupAlgebraQuantumUniverse in
/-- **Existence of a quantum universe, and of non-trivial ones.** Over every commutative ring a
    quantum universe exists. Over every non-zero commutative ring and for every finite commutative
    group `G ≠ 1`, the `G`-graded `R`-modules with aether object the group algebra `R[G]` in
    degree `1` are a model. Its aether object has non-zero augmentation ideal and is not
    isomorphic to the unit. The frame coaction records the degree and is universal, the coproduct
    is that of the Hopf algebra, the Haar integral is the coefficient of the identity, the left
    and right traces agree on `R[G]`, and the causal axioms hold. -/
-- Ref: [leitner2026] §1-quantum-universes/quantum-universe-exists
theorem QuantumUniverse.exists_with_nontrivial (R : Type w) [CommRing R] :
    Nonempty (QuantumUniverse.{w + 1, w, w} R) ∧
      (Nontrivial R → ∀ (G : Type) [CommGroup G] [Fintype G] [DecidableEq G] [Nontrivial G],
        HasAugmentation (model R G).transcribedHopfHaar ∧
        IsEmpty ((model R G).transcribedHopfHaar.obj ≅ 𝟙_ (model R G).D) ∧
        Nonempty (PeterWeylFrobeniusTruncation (model R G).transcribedHopfHaar) ∧
        ∀ (α : Type) [DistribLattice α] [OrderBot α],
          Nonempty (QUModel.CausalChirality.{w + 1, w, w + 1, w, w, 0, w} (model R G) α)) :=
  ⟨QuantumUniverse.exists_instance R, fun _ G => model_nontrivial R G⟩

end QOU
