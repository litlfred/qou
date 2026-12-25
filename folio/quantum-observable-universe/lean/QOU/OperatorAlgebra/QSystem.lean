import QOU.OperatorAlgebra.SpecialFrobenius
import Mathlib.Algebra.Order.Star.Basic
import Mathlib.Algebra.Star.Module
import Mathlib.Tactic.Abel

/-!
# Q-systems, and the positive cone of an endomorphism algebra

Everything here is over a commutative star ring `R`.

* `IsQSystem γ`: the unit is an isometry, `μ` composed with its adjoint is `γ`, and the Frobenius
  relation holds. These are the normalised special C*-Frobenius algebras of Longo and Rehren.
* `EndModel X 𝒜`: a star ring `𝒜` with a positive cone that models the endomorphisms of `X`, with
  the positive elements the morphisms `g ≫ dag g`. The product of `𝒜` is written in diagram order.
* `EndModel.conv_nonneg`: the convolution of two positive endomorphisms is positive.
* `smul_smul_le_of_corner`: a positive element is bounded below by its compression to a corner on
  which it is a scalar.

Sources: S. Carpi, T. Gaudio, L. Giorgetti and R. Hillier, arXiv:2211.12790, Definitions 2.5 to
2.16; M. Bischoff, Y. Kawahigashi, R. Longo and K.-H. Rehren (2015), Section 3.1.
-/

open CategoryTheory MonoidalCategory MonObj

namespace QOU.OperatorAlgebra

open DaggerMonoidal

universe v u

variable {R : Type*} {C : Type u} [CommRing R] [StarRing R] [Category.{v} C] [Preadditive C]
  [Linear R C] [MonoidalCategory C] [DaggerMonoidal R C] {X : C}

/-- A Q-system: an algebra with isometric unit whose multiplication `μ` satisfies `μ μ* = γ`, and
the Frobenius relation between `μ` and the comultiplication `μ*`. -/
structure IsQSystem (X : C) [MonObj X] (γ : R) : Prop where
  unit : η ≫ dag (η : 𝟙_ C ⟶ X) = 𝟙 (𝟙_ C)
  special : dag (μ : X ⊗ X ⟶ X) ≫ μ = γ • 𝟙 X
  frobenius : X ◁ dag (μ : X ⊗ X ⟶ X) ≫ (α_ X X X).inv ≫ μ ▷ X = μ ≫ dag (μ : X ⊗ X ⟶ X)

/-- The Frobenius relation on the other side is the adjoint of `IsQSystem.frobenius`. -/
theorem IsQSystem.frobenius' [MonObj X] {γ : R} (h : IsQSystem X γ) :
    dag (μ : X ⊗ X ⟶ X) ▷ X ≫ (α_ X X X).hom ≫ X ◁ μ = μ ≫ dag (μ : X ⊗ X ⟶ X) := by
  have ha : dag (α_ X X X).inv = (α_ X X X).hom := by rw [← dag_associator, dag_dag]
  have h1 := congrArg dag h.frobenius
  simpa only [dag_comp, dag_dag, dag_whiskerLeft, dag_whiskerRight, ha, Category.assoc] using h1

/-- A star ring with a positive cone that models `X ⟶ X`, in diagram order. -/
structure EndModel (R : Type*) {C : Type u} [CommRing R] [StarRing R] [Category.{v} C]
    [Preadditive C] [Linear R C] [MonoidalCategory C] [DaggerMonoidal R C] (X : C) (𝒜 : Type*)
    [Ring 𝒜] [StarRing 𝒜] [PartialOrder 𝒜] [Algebra R 𝒜] where
  equiv : (X ⟶ X) ≃+ 𝒜
  map_smul : ∀ (r : R) (f : X ⟶ X), equiv (r • f) = r • equiv f
  map_id : equiv (𝟙 X) = 1
  map_comp : ∀ f g : X ⟶ X, equiv (f ≫ g) = equiv f * equiv g
  map_dag : ∀ f : X ⟶ X, equiv (dag f) = star (equiv f)
  nonneg_iff : ∀ {T : X ⟶ X}, 0 ≤ equiv T ↔ ∃ g : X ⟶ X, T = g ≫ dag g
  nonneg_comp_dag : ∀ {Z : C} (f : X ⟶ Z), 0 ≤ equiv (f ≫ dag f)

/-- The convolution of positive endomorphisms is positive. -/
theorem EndModel.conv_nonneg {𝒜 : Type*} [Ring 𝒜] [StarRing 𝒜] [PartialOrder 𝒜] [Algebra R 𝒜]
    (φ : EndModel R X 𝒜) [MonObj X] {T S : X ⟶ X} (hT : 0 ≤ φ.equiv T) (hS : 0 ≤ φ.equiv S) :
    0 ≤ φ.equiv (conv T S) := by
  obtain ⟨g, rfl⟩ := φ.nonneg_iff.1 hT
  obtain ⟨h, rfl⟩ := φ.nonneg_iff.1 hS
  rw [conv_sq]
  exact φ.nonneg_comp_dag _

/-- Let `e` be self-adjoint with `e² = α e`, and `y` positive with `e y = y e = τ e`. Then
`α² y ≥ α τ e`: the difference is the compression of `y` by `α - e`. -/
theorem smul_smul_le_of_corner {𝒜 : Type*} [Ring 𝒜] [StarRing 𝒜] [PartialOrder 𝒜]
    [StarOrderedRing 𝒜] [Algebra R 𝒜] [StarModule R 𝒜] {y e : 𝒜} (hy : 0 ≤ y) (he : star e = e)
    {α τ : R} (hα : star α = α) (hee : e * e = α • e) (hey : e * y = τ • e)
    (hye : y * e = τ • e) : α • τ • e ≤ α • α • y := by
  have h := star_right_conjugate_nonneg hy (α • 1 - e)
  have h1 : (α • 1 - e) * y * star (α • 1 - e) = α • α • y - α • τ • e := by
    simp only [star_sub, star_smul, star_one, hα, he, sub_mul, mul_sub, smul_mul_assoc,
      mul_smul_comm, _root_.one_mul, _root_.mul_one, hey, hye, hee, smul_comm τ α, smul_sub]
    abel
  rw [h1] at h
  exact sub_nonneg.1 h

end QOU.OperatorAlgebra
