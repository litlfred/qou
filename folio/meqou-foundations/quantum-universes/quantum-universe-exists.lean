import QOU.Core.CategoricalFoundations
import QOU.Core.TrivialWitness
import QOU.Core.GroupAlgebraQuantumUniverse
import CompactQuantumMetrics.GradedModulesQuantumUniverse


/-!
# QOU.QuantumUniverse.exists_strand_universe — existence of a quantum universe

The `G`-graded `R`-modules, `G` abelian, with aether `R[G]`: a quantum universe with universal frame, over every
commutative ring. The older statements are about R-Mod: with A = R (`exists_instance`), and with
A = R[G] and a chosen frame, not universal for G ≠ 1 (`exists_with_nontrivial`, `exists_three_axioms`).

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
    [`QOU/QuantumObservableUniverse/TrivialWitness.lean`](../../quantum-observable-universe/lean/QOU/QuantumObservableUniverse/TrivialWitness.lean);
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
    quantum universe exists. Over every non-zero commutative ring and for every finite group
    `G ≠ 1`, the model with aether object the group algebra `R[G]` has non-zero augmentation
    ideal, and its aether object is not isomorphic to the unit. The coproduct is that of the
    Hopf algebra, the Haar integral is the coefficient of the identity, the left and right
    traces agree on `R[G]`, and the causal axioms hold. -/
-- Ref: [leitner2026] §1-quantum-universes/quantum-universe-exists
theorem QuantumUniverse.exists_with_nontrivial (R : Type w) [CommRing R] :
    Nonempty (QuantumUniverse.{w + 1, w, w} R) ∧
      (Nontrivial R → ∀ (G : Type) [Group G] [Fintype G] [DecidableEq G] [Nontrivial G],
        HasAugmentation (model R G).transcribedHopfHaar ∧
        IsEmpty ((model R G).transcribedHopfHaar.obj ≅ 𝟙_ (model R G).D) ∧
        Nonempty (PeterWeylFrobeniusTruncation (model R G).transcribedHopfHaar) ∧
        ∀ (α : Type) [DistribLattice α] [OrderBot α],
          Nonempty (QUModel.CausalChirality.{w + 1, w, w + 1, w, w, 0, w} (model R G) α)) :=
  ⟨QuantumUniverse.exists_instance R, fun _ G => model_nontrivial R G⟩

open CategoryTheory MonoidalCategory Core.FunctorialModels GroupAlgebraQuantumUniverse in
/-- **Existence of a quantum universe with a chosen frame, and a model of it.** Over every
    commutative ring `R` and for every group `G`, the group algebra `R[G]` satisfies the conditions, and the pair
    `(C, A)` is the one under the model `model R G`. For a finite group `G ≠ 1` over a non-zero ring its aether
    object has non-zero augmentation ideal and is not the unit, and the causal condition on the model holds. -/
-- Ref: [leitner2026] §1-quantum-universes/quantum-universe-exists
theorem QuantumUniverse.exists_three_axioms (R : Type w) [CommRing R] (G : Type) [Group G] [DecidableEq G] :
    (∃ U : ThreeAxiomUniverse.{w + 1, w}, U.toRingFree = (model R G).base) ∧
      (Nontrivial R → Finite G → Nontrivial G →
        HasAugmentation (model R G).transcribedHopfHaar ∧
        IsEmpty ((model R G).transcribedHopfHaar.obj ≅ 𝟙_ (model R G).D) ∧
        ∀ (α : Type) [DistribLattice α] [OrderBot α],
          Nonempty (QUModel.CausalChirality.{w + 1, w, w + 1, w, w, 0, w} (model R G) α)) :=
  Core.FunctorialModels.exists_three_axioms R G

open CategoryTheory MonoidalCategory Core.FunctorialModels GradedModules in
/-- **Existence of a quantum universe, and a model of it.** Over every commutative ring `R` and for every abelian
    group `G`, the `G`-graded `R`-modules with aether `R[G]`, whose frame reads the degree, are a quantum universe:
    the frame is universal. The quantum universe is the one under the model `model R G`. The coefficient of the
    identity is an invariant integral with value `1` on the unit. If `R ≠ 0` and `G ≠ 1`, the aether has non-zero
    augmentation ideal and is not the unit. The causal condition on the model holds. -/
-- Ref: [leitner2026] §1-quantum-universes/quantum-universe-exists
theorem QuantumUniverse.exists_strand_universe (R : Type w) [CommRing R] (G : Type) [CommGroup G] [DecidableEq G] :
    (model R G).base = strandUniverse R G ∧ TimeMoves (Cat R G) ∧
      (∃ I : aether R G ⟶ 𝟙_ (Cat R G), MathlibExt.TimeSymmetric.LeftInvariant I ∧
        MathlibExt.TimeSymmetric.RightInvariant I ∧
        MonObj.one (X := aether R G) ≫ I = 𝟙 (𝟙_ (Cat R G))) ∧
      (Nontrivial R → Nontrivial G → (∃ d : 𝟙_ (Cat R G) ⟶ aether R G, d ≠ 0 ∧ d ≫ ComonObj.counit = 0) ∧
        IsEmpty (aether R G ≅ 𝟙_ (Cat R G))) ∧
      ∀ (α : Type) [DistribLattice α] [OrderBot α], Nonempty (CausalDescent.{0, w} α) :=
  GradedModules.exists_strand_universe R G

end QOU
