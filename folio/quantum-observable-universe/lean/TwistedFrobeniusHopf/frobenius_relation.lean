import Mathlib.LinearAlgebra.TensorProduct.Associator
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# QOU.frobenius_relation — the Frobenius relation

**Proposition** ([`prop:frobenius-relation`](../../../quantum-observable-universe/quantum-universes/frobenius-relation.md)).

`frobenius_relation_monoidal` is the statement of the proposition: in any monoidal category
`C` (no ground ring, no braiding needed), for an object `A` with an associative multiplication
`μ : A ⊗ A ⟶ A` and any copairing `γ : 𝟙_ C ⟶ A ⊗ A`, the comultiplication
`Δ_μ = ρ⁻¹ ≫ (A ◁ γ) ≫ α⁻¹ ≫ (μ ▷ A)` satisfies

    (A ◁ Δ_μ) ≫ α⁻¹ ≫ (μ ▷ A) = μ ≫ Δ_μ        as morphisms `A ⊗ A ⟶ A ⊗ A`.

The proof is associativity of `μ` plus naturality of the unitor and associator and the
interchange law; the remaining structural morphisms are matched by the `monoidal` coherence
tactic. `frobenius_relation` below is the same relation for an `R`-algebra in `R`-modules.

For an algebra `A` with Frobenius form `ε` and copairing `γ ∈ A ⊗ A`
(snake identity `∑ ε(a γ'ᵢ) γ''ᵢ = a`), the comultiplication
`Δ_μ = (μ ⊗ id) ∘ (id ⊗ γ)` satisfies

    (μ ⊗ id) ∘ (id ⊗ Δ_μ) = Δ_μ ∘ μ        as maps `A ⊗ A → A ⊗ A`.

-- Ref: [leitner2026] quantum-observable-universe/quantum-universes/frobenius-relation.md
-- Ref: [kock2004] Frobenius algebras and 2D TQFTs, §2.3
-/

open TensorProduct

namespace QOU

section Monoidal

open CategoryTheory MonoidalCategory

variable {C : Type*} [Category C] [MonoidalCategory C]

/-- The comultiplication defined by a copairing `γ : 𝟙_ C ⟶ A ⊗ A`:
`Δ_μ = ρ⁻¹ ≫ (A ◁ γ) ≫ α⁻¹ ≫ (μ ▷ A) : A ⟶ A ⊗ A`. -/
def monoidalFrobeniusComul (A : C) (μ : A ⊗ A ⟶ A) (γ : 𝟙_ C ⟶ A ⊗ A) : A ⟶ A ⊗ A :=
  (ρ_ A).inv ≫ A ◁ γ ≫ (α_ A A A).inv ≫ μ ▷ A

/-- **Frobenius relation in a monoidal category** ([`prop:frobenius-relation`]).

For an object `A` of a monoidal category with an associative multiplication `μ` and any
copairing `γ`, `(A ◁ Δ_μ) ≫ α⁻¹ ≫ (μ ▷ A) = μ ≫ Δ_μ`. Only associativity of `μ` is used. -/
theorem frobenius_relation_monoidal (A : C) (μ : A ⊗ A ⟶ A) (γ : 𝟙_ C ⟶ A ⊗ A)
    (hassoc : μ ▷ A ≫ μ = (α_ A A A).hom ≫ A ◁ μ ≫ μ) :
    A ◁ monoidalFrobeniusComul A μ γ ≫ (α_ A A A).inv ≫ μ ▷ A =
      μ ≫ monoidalFrobeniusComul A μ γ := by
  unfold monoidalFrobeniusComul
  -- right-hand side: move `μ` past `ρ⁻¹` and `γ`, then use associativity of `μ`
  rw [rightUnitor_inv_naturality_assoc, ← whisker_exchange_assoc,
    associator_inv_naturality_left_assoc, ← comp_whiskerRight, hassoc]
  -- left-hand side: move the inner `μ ▷ A` past `α⁻¹`
  simp only [MonoidalCategory.whiskerLeft_comp, Category.assoc]
  rw [associator_inv_naturality_middle_assoc, ← comp_whiskerRight]
  simp only [comp_whiskerRight]
  -- both sides are now `γ`, then `μ` twice, joined by structural morphisms
  monoidal

end Monoidal

/-- Frobenius data on an `R`-algebra `A`: a form `ε : A → R` and a copairing
`γ ∈ A ⊗ A` satisfying the snake identity `∑ ε(a γ'ᵢ) γ''ᵢ = a`, i.e. `γ` is
the copairing of the non-degenerate pairing `⟨a, b⟩ = ε(a b)`. -/
class FrobeniusCopairingData (R : Type*) [CommRing R] (A : Type*) [Ring A]
    [Algebra R A] where
  /-- The Frobenius form `∫_A`. -/
  ε : A →ₗ[R] R
  /-- The copairing `γ = ∑ γ'ᵢ ⊗ γ''ᵢ`. -/
  γ : A ⊗[R] A
  /-- Snake identity: `∑ ⟨a, γ'ᵢ⟩ γ''ᵢ = a`. -/
  snake : ∀ a : A,
    TensorProduct.lid R A (LinearMap.rTensor A (ε ∘ₗ LinearMap.mulLeft R a) γ) = a

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The comultiplication `Δ_μ = (μ ⊗ id) ∘ (id ⊗ γ)`, i.e.
`Δ_μ(b) = ∑ μ(b ⊗ γ'ᵢ) ⊗ γ''ᵢ`. -/
noncomputable def frobeniusComul [F : FrobeniusCopairingData R A] :
    A →ₗ[R] A ⊗[R] A :=
  LinearMap.rTensor A (LinearMap.mul' R A) ∘ₗ
    (TensorProduct.assoc R A A A).symm.toLinearMap ∘ₗ
    (TensorProduct.mk R A (A ⊗[R] A)).flip F.γ

/-- **Frobenius relation** ([`prop:frobenius-relation`]).

`(μ ⊗ id) ∘ (id ⊗ Δ_μ) = Δ_μ ∘ μ` as `R`-linear maps `A ⊗ A → A ⊗ A`.

The proof is associativity of `μ`, checked on pure tensors and on the
summands of `γ`. It uses only the copairing form of `Δ_μ`. The snake identity
is what makes this `Δ_μ` the transpose of `μ` under the pairing
`⟨a, b⟩ = ε(a b)`; that equivalence of the two descriptions of the
comultiplication is standard [kock2004, §2.3] and is cited, not formalised.

Until 2026-11-21 this theorem was stated over a context of bare types and
functions with no axioms, first proved by projecting a field that was the
conclusion, then left as a `sorry` (round-trip audit pass 2, C09; QA on
#8888). -/
theorem frobenius_relation [F : FrobeniusCopairingData R A] :
    LinearMap.rTensor A (LinearMap.mul' R A) ∘ₗ
        (TensorProduct.assoc R A A A).symm.toLinearMap ∘ₗ
        LinearMap.lTensor A (frobeniusComul (R := R) (A := A))
      = frobeniusComul (R := R) (A := A) ∘ₗ LinearMap.mul' R A := by
  apply TensorProduct.ext'
  intro a b
  simp only [LinearMap.comp_apply, LinearMap.lTensor_tmul, frobeniusComul,
    LinearEquiv.coe_coe, LinearMap.mul'_apply, LinearMap.flip_apply,
    TensorProduct.mk_apply]
  induction F.γ using TensorProduct.induction_on with
  | zero => simp
  | tmul x y => simp [mul_assoc]
  | add x y hx hy => simp_all [TensorProduct.tmul_add]

end QOU
