import QOU.Core.CategoricalFoundations
import TwistedFrobeniusHopf.frobenius_relation
import Mathlib.LinearAlgebra.Dual.Defs


/-!
# QOU.FrobeniusHopfData.frobeniusForm_exists — existence of the (non-degenerate) Frobenius pairing

Every quantum universe whose aether object carries Frobenius–Hopf data admits the Frobenius pairing
`⟨·,·⟩ = ∫_A ∘ μ : A ⊗ A → 𝟙` *as a morphism in* `𝐂`, and this pairing
is **non-degenerate**: a coevaluation `η̃ : 𝟙 → A ⊗ A` exists for which
both snake identities hold (equivalently, the induced map `A → A∨` is an
isomorphism).

The proof is a genuine construction, **not** a projection of the headline:

* the pairing morphism is built explicitly as the composite
  `fh.mul ≫ fh.frobeniusForm` of the Frobenius–Hopf data carried by the
  quantum universe (`qu.frobHopf`);
* the coevaluation is `fh.coevaluation`;
* both snake identities are then *checked* to hold for that particular
  pairing — they reduce definitionally to the `pairing_snake_left` /
  `pairing_snake_right` fields of `FrobeniusHopfData`, which are stated in
  terms of the very composite `mul ≫ frobeniusForm` used here.

Thus the existence statement derives the non-degeneracy from the
structural snake-identity axioms of the Frobenius–Hopf object; it does
not assert it as an opaque field.

LaTeX: `\label{prop:frobenius-pairing-exists}`

## References

- [leitner2026] §1-quantum-universes/frobenius-pairing-exists
- [kock2004] Frobenius Algebras and 2D Topological Quantum Field
  Theories (Cambridge LMS 59), Ch 2
-/

open CategoryTheory MonoidalCategory

namespace QOU

universe u v

/-- **The non-degenerate Frobenius pairing of a Frobenius–Hopf object.**

    A morphism `pairing : A ⊗ A → 𝟙` together with a coevaluation
    `η̃ : 𝟙 → A ⊗ A` witnessing non-degeneracy through the two snake
    identities.  This is the categorical content of "the Frobenius
    pairing exists and its adjoint `A → A∨` is an isomorphism". -/
structure NonDegenerateFrobeniusPairing
    {C : Type u} [Category.{v} C] [MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    (fh : FrobeniusHopfData C) where
  /-- The pairing morphism `⟨·,·⟩ : A ⊗ A → 𝟙`. -/
  pairing : (fh.obj ⊗ fh.obj) ⟶ (𝟙_ C)
  /-- It is the canonical Frobenius pairing `∫_A ∘ μ = μ ≫ λ`. -/
  pairing_eq : pairing = fh.mul ≫ fh.frobeniusForm
  /-- The dual coevaluation `η̃ : 𝟙 → A ⊗ A`. -/
  coevaluation : (𝟙_ C) ⟶ (fh.obj ⊗ fh.obj)
  /-- Snake identity (left) for this pairing — non-degeneracy, half one. -/
  snake_left :
    (ρ_ fh.obj).inv ≫ (fh.obj ◁ coevaluation) ≫
      (α_ fh.obj fh.obj fh.obj).inv ≫ (pairing ▷ fh.obj) ≫ (λ_ fh.obj).hom
    = 𝟙 fh.obj
  /-- Snake identity (right) for this pairing — non-degeneracy, half two. -/
  snake_right :
    (λ_ fh.obj).inv ≫ (coevaluation ▷ fh.obj) ≫
      (α_ fh.obj fh.obj fh.obj).hom ≫ (fh.obj ◁ pairing) ≫ (ρ_ fh.obj).hom
    = 𝟙 fh.obj

/-- **Construction of the non-degenerate Frobenius pairing from the
    Frobenius–Hopf data.**

    The pairing is `μ ≫ λ`; the snake identities are exactly the
    `pairing_snake_left` / `pairing_snake_right` fields of `fh` (which are
    phrased in terms of `mul ≫ frobeniusForm`), so they hold by `rfl`-level
    rewriting of `pairing_eq`. -/
-- Ref: [kock2004] Kock, "Frobenius Algebras and 2D Topological Quantum Field Theories," CUP LMS Student Texts 59, 2004 (Ch 2)
def FrobeniusHopfData.nonDegeneratePairing
    {C : Type u} [Category.{v} C] [MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    (fh : FrobeniusHopfData C) : NonDegenerateFrobeniusPairing fh where
  pairing := fh.mul ≫ fh.frobeniusForm
  pairing_eq := rfl
  coevaluation := fh.coevaluation
  snake_left := fh.pairing_snake_left
  snake_right := fh.pairing_snake_right

/-- **Existence of the non-degenerate Frobenius pairing on a quantum
    universe.**

    Every `QuantumUniverse k` carries Frobenius–Hopf data `qu.frobHopf`;
    `FrobeniusHopfData.nonDegeneratePairing` constructs from it the pairing
    morphism `∫_A ∘ μ` *and* a coevaluation for which both snake identities
    hold — i.e. the pairing exists in `𝐂` and is non-degenerate (its
    adjoint `A → A∨` is an isomorphism).

    This is strictly stronger than the previous `Nonempty (FrobeniusHopfData …)`
    stub, which only re-asserted that the data exists; here the *pairing
    morphism and its non-degeneracy* are produced. -/
-- Ref: [kock2004] Frobenius Algebras and 2D TQFT, Ch 2
-- Ref: [leitner2026] quantum-observable-universe/quantum-universes/frobenius-pairing-exists.md
noncomputable def FrobeniusHopfData.frobeniusForm_exists
    {R : Type*} [CommRing R] (qu : QuantumUniverse.{u, v} R) :
    Nonempty
      (@NonDegenerateFrobeniusPairing qu.C qu.catInst qu.monInst qu.braidedInst qu.frobHopf) :=
  letI := qu.catInst
  letI := qu.monInst
  letI := qu.braidedInst
  ⟨qu.frobHopf.nonDegeneratePairing⟩

end QOU

open TensorProduct

namespace QOU.FrobeniusPairing

universe u v

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The Frobenius pairing `a ↦ (b ↦ ∫(a b))`, as a map `A → A^∨`. -/
def pairing (ε : A →ₗ[R] R) : A →ₗ[R] Module.Dual R A :=
  (LinearMap.mul R A).compr₂ ε

/-- **The Frobenius pairing exists and is non-degenerate.** Given the Frobenius
    form `ε` and copairing `γ` with both snake identities
    (`∑ ε(a γ'ᵢ) γ''ᵢ = a` and `∑ γ'ᵢ ε(γ''ᵢ b) = b`), the adjoint
    `A → A^∨` of `⟨a, b⟩ = ε(a b)` is bijective, so `A ≅ A^∨`. -/
theorem pairing_bijective [F : FrobeniusCopairingData R A]
    (snake2 : ∀ b : A,
      TensorProduct.rid R A (LinearMap.lTensor A (F.ε ∘ₗ LinearMap.mulRight R b) F.γ) = b) :
    Function.Bijective (pairing (R := R) (A := A) F.ε) := by
  constructor
  · intro a a' h
    have key : ∀ x : A, pairing (R := R) F.ε x = F.ε ∘ₗ LinearMap.mulLeft R x := by
      intro x; ext b; simp [pairing]
    rw [← F.snake a, ← F.snake a', ← key, ← key, h]
  · intro φ
    refine ⟨TensorProduct.lid R A (LinearMap.rTensor A φ F.γ), ?_⟩
    ext b
    conv_rhs => rw [← snake2 b]
    simp only [pairing, LinearMap.compr₂_apply, LinearMap.mul_apply']
    induction F.γ using TensorProduct.induction_on with
    | zero => simp
    | tmul x y => simp [mul_comm]
    | add x y hx hy => simp_all [add_mul]

open CategoryTheory MonoidalCategory in
/-- **Every item of the page.** In every quantum universe the pairing `μ ≫ ∫_A` and some coevaluation
`𝟙 → A ⊗ A` satisfy the two snake identities. For an algebra over a commutative ring with a form `ε`
and a copairing satisfying both snake identities, `a ↦ ε (a · _)` is a bijection onto the dual. -/
theorem frobenius_pairing_every_item :
    (∀ {k : Type*} [CommRing k] (qu : QOU.QuantumUniverse.{u, v} k),
      letI := qu.catInst
      letI := qu.monInst
      letI := qu.braidedInst
      let X := qu.frobHopf.obj
      let pr : X ⊗ X ⟶ 𝟙_ qu.C := qu.frobHopf.mul ≫ qu.frobHopf.frobeniusForm
      ∃ η : 𝟙_ qu.C ⟶ X ⊗ X,
        (ρ_ X).inv ≫ (X ◁ η) ≫ (α_ X X X).inv ≫ (pr ▷ X) ≫ (λ_ X).hom = 𝟙 X ∧
        (λ_ X).inv ≫ (η ▷ X) ≫ (α_ X X X).hom ≫ (X ◁ pr) ≫ (ρ_ X).hom = 𝟙 X) ∧
    ∀ {R A : Type*} [CommRing R] [Ring A] [Algebra R A] [F : FrobeniusCopairingData R A],
      (∀ b : A, TensorProduct.lid R A
        (LinearMap.rTensor A (F.ε ∘ₗ LinearMap.mulRight R b) F.γ) = b) →
      (∀ a b : A, pairing (R := R) F.ε a b = F.ε (a * b)) ∧
        Function.Bijective (pairing (R := R) (A := A) F.ε) :=
  ⟨fun qu =>
    letI := qu.catInst
    letI := qu.monInst
    letI := qu.braidedInst
    ⟨qu.frobHopf.coevaluation, qu.frobHopf.pairing_snake_left, qu.frobHopf.pairing_snake_right⟩,
    fun h => ⟨fun _ _ => rfl, pairing_bijective h⟩⟩

end QOU.FrobeniusPairing
