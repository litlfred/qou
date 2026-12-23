import MathlibExt.QuantumSL2.NaturalEnd
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.Matrix.ToLin

/-!
# Endomorphisms of `X ⊗ X` under a monoidal functor to modules

Let `F` be a monoidal functor from a braided category to the modules over a commutative ring `R`, and let `F X` have a
basis with two elements in which the image of the braiding of `X` is a unit multiple of `braiding q`. If `q⁴ - 1` is not
a zero divisor, the image of every endomorphism of `X ⊗ X` is a combination of the identity and the cup-cap
(`exists_fibreMatrix_eq`).
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal

namespace MathlibExt.QuantumSL2

universe v₁ v₂ u₁ u₂ u

section Monoidal

variable {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
variable {D : Type u₂} [Category.{v₂} D] [MonoidalCategory D]

/-- The image of an endomorphism of `X ⊗ X`, as an endomorphism of `F X ⊗ F X`. -/
def fibreEnd (F : C ⥤ D) [F.Monoidal] (X : C) (f : X ⊗ X ⟶ X ⊗ X) : F.obj X ⊗ F.obj X ⟶ F.obj X ⊗ F.obj X :=
  μ F X X ≫ F.map f ≫ δ F X X

/-- An endomorphism `c` of `Y ⊗ Y` moves the third factor of `(Y ⊗ Y) ⊗ Y` past the second and then the first. -/
def passThird (Y : D) (c : Y ⊗ Y ⟶ Y ⊗ Y) : (Y ⊗ Y) ⊗ Y ⟶ Y ⊗ Y ⊗ Y :=
  (α_ Y Y Y).hom ≫ Y ◁ c ≫ (α_ Y Y Y).inv ≫ c ▷ Y ≫ (α_ Y Y Y).hom

theorem passThird_fibreEnd (F : C ⥤ D) [F.Monoidal] (X : C) :
    passThird (F.obj X) (fibreEnd F X (β_ X X).hom) =
      μ F X X ▷ F.obj X ≫ μ F (X ⊗ X) X ≫ F.map (β_ (X ⊗ X) X).hom ≫ δ F X (X ⊗ X) ≫ F.obj X ◁ δ F X X := by
  have h : (β_ (X ⊗ X) X).hom =
      (α_ X X X).hom ≫ X ◁ (β_ X X).hom ≫ (α_ X X X).inv ≫ (β_ X X).hom ▷ X ≫ (α_ X X X).hom := by
    simp [BraidedCategory.braiding_tensor_left_hom]
  rw [h]
  simp only [passThird, fibreEnd, F.map_comp, Functor.Monoidal.map_associator, Functor.Monoidal.map_associator_inv,
    Functor.Monoidal.map_whiskerLeft, Functor.Monoidal.map_whiskerRight, Category.assoc,
    MonoidalCategory.whiskerLeft_comp, comp_whiskerRight, Functor.Monoidal.μ_δ_assoc, Category.comp_id,
    Functor.Monoidal.whiskerRight_μ_δ_assoc, Functor.Monoidal.whiskerLeft_μ_δ]

/-- The image of an endomorphism of `X ⊗ X` slides past a third factor. -/
theorem fibreEnd_natural (F : C ⥤ D) [F.Monoidal] (X : C) (f : X ⊗ X ⟶ X ⊗ X) :
    fibreEnd F X f ▷ F.obj X ≫ passThird (F.obj X) (fibreEnd F X (β_ X X).hom) =
      passThird (F.obj X) (fibreEnd F X (β_ X X).hom) ≫ F.obj X ◁ fibreEnd F X f := by
  rw [passThird_fibreEnd]
  have h := congrArg F.map (BraidedCategory.braiding_naturality_left f X)
  rw [F.map_comp, F.map_comp, Functor.Monoidal.map_whiskerLeft, Functor.Monoidal.map_whiskerRight] at h
  have h' := congrArg (fun g => μ F X X ▷ F.obj X ≫ μ F (X ⊗ X) X ≫ g ≫ δ F X (X ⊗ X) ≫ F.obj X ◁ δ F X X) h
  simp only [Category.assoc, Functor.Monoidal.μ_δ_assoc] at h'
  simp only [fibreEnd, comp_whiskerRight, Category.assoc, MonoidalCategory.whiskerLeft_comp,
    Functor.Monoidal.whiskerRight_δ_μ_assoc, Functor.Monoidal.whiskerLeft_δ_μ_assoc]
  exact h'

end Monoidal

section Matrices

open TensorProduct

variable {R : Type u} [CommRing R] {Y : ModuleCat.{u} R} (b : Module.Basis (Fin 2) R Y)

/-- The matrix of an endomorphism of `Y ⊗ Y` in the basis `bᵢ ⊗ bⱼ`. -/
noncomputable def pairMatrix (g : Y ⊗ Y ⟶ Y ⊗ Y) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R :=
  LinearMap.toMatrix (b.tensorProduct b) (b.tensorProduct b) g.hom

theorem hom_tmul (g : Y ⊗ Y ⟶ Y ⊗ Y) (i j : Fin 2) :
    g.hom (b i ⊗ₜ[R] b j) = ∑ k, ∑ l, pairMatrix b g (k, l) (i, j) • (b k ⊗ₜ[R] b l) := by
  have h := (b.tensorProduct b).sum_repr (g.hom (b i ⊗ₜ[R] b j))
  rw [← h, Fintype.sum_prod_type]
  simp only [pairMatrix, LinearMap.toMatrix_apply, Module.Basis.tensorProduct_apply]
  rfl

theorem pairMatrix_injective : Function.Injective (pairMatrix b) := fun _ _ h =>
  ModuleCat.hom_ext ((LinearMap.toMatrix (b.tensorProduct b) (b.tensorProduct b)).injective h)

theorem tmul_hom_tmul (g : Y ⊗ Y ⟶ Y ⊗ Y) (x i j : Fin 2) : (Y ◁ g).hom (b x ⊗ₜ[R] (b i ⊗ₜ[R] b j)) =
    ∑ k, ∑ l, pairMatrix b g (k, l) (i, j) • (b x ⊗ₜ[R] (b k ⊗ₜ[R] b l) : Y ⊗[R] (Y ⊗[R] Y)) :=
  (congrArg (fun t : Y ⊗[R] Y => (b x ⊗ₜ[R] t : Y ⊗[R] (Y ⊗[R] Y))) (hom_tmul b g i j)).trans (by
    simp only [TensorProduct.tmul_sum, TensorProduct.tmul_smul])

theorem hom_tmul_tmul (g : Y ⊗ Y ⟶ Y ⊗ Y) (i j x : Fin 2) : (g ▷ Y).hom ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b x) =
    ∑ k, ∑ l, pairMatrix b g (k, l) (i, j) • ((b k ⊗ₜ[R] b l) ⊗ₜ[R] b x : (Y ⊗[R] Y) ⊗[R] Y) :=
  (congrArg (fun t : Y ⊗[R] Y => (t ⊗ₜ[R] b x : (Y ⊗[R] Y) ⊗[R] Y)) (hom_tmul b g i j)).trans (by
    simp only [TensorProduct.sum_tmul, ← TensorProduct.smul_tmul'])

theorem passThird_tmul (c : Y ⊗ Y ⟶ Y ⊗ Y) (i j k : Fin 2) :
    (passThird Y c).hom ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k) = ∑ x, ∑ y, ∑ z,
      (∑ m, pairMatrix b c (x, y) (i, m) * pairMatrix b c (m, z) (j, k)) •
        (b x ⊗ₜ[R] (b y ⊗ₜ[R] b z) : Y ⊗[R] (Y ⊗[R] Y)) := by
  obtain ⟨A, hA⟩ : ∃ A : (Y ⊗[R] Y) ⊗[R] Y →ₗ[R] Y ⊗[R] (Y ⊗[R] Y), A = (α_ Y Y Y).hom.hom := ⟨_, rfl⟩
  obtain ⟨L, hL⟩ : ∃ L : Y ⊗[R] (Y ⊗[R] Y) →ₗ[R] Y ⊗[R] (Y ⊗[R] Y),
      L = ((α_ Y Y Y).inv ≫ c ▷ Y ≫ (α_ Y Y Y).hom).hom := ⟨_, rfl⟩
  have e3 : ∀ m z, L (b i ⊗ₜ[R] (b m ⊗ₜ[R] b z)) =
      ∑ x, ∑ y, pairMatrix b c (x, y) (i, m) • (b x ⊗ₜ[R] (b y ⊗ₜ[R] b z)) := fun m z => by
    have e4 : L (b i ⊗ₜ[R] (b m ⊗ₜ[R] b z)) = A ((c ▷ Y).hom ((b i ⊗ₜ[R] b m) ⊗ₜ[R] b z)) := by rw [hL, hA]; rfl
    have e5 : ∀ x y, A ((b x ⊗ₜ[R] b y) ⊗ₜ[R] b z) = b x ⊗ₜ[R] (b y ⊗ₜ[R] b z) := fun _ _ => by rw [hA]; rfl
    rw [e4, hom_tmul_tmul]
    simp only [map_sum, map_smul, e5]
  have e1 : (passThird Y c).hom ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k) = L ((Y ◁ c).hom (b i ⊗ₜ[R] (b j ⊗ₜ[R] b k))) := by
    rw [hL]; rfl
  have e6 : L ((Y ◁ c).hom (b i ⊗ₜ[R] (b j ⊗ₜ[R] b k))) =
      ∑ m, ∑ z, pairMatrix b c (m, z) (j, k) • L (b i ⊗ₜ[R] (b m ⊗ₜ[R] b z)) := by
    have := congrArg L (tmul_hom_tmul b c i j k)
    refine this.trans ?_
    simp only [map_sum, map_smul]
  refine (e1.trans e6).trans ?_
  simp only [e3, Fin.sum_univ_two]
  module

/-- An endomorphism of `Y ⊗ Y` slides past a third factor for a unit multiple of `braiding q` only if its matrix does. -/
theorem slides_of_natural {q r : Rˣ} {c g : Y ⊗ Y ⟶ Y ⊗ Y} (hc : pairMatrix b c = (r : R) • braiding q)
    (h : g ▷ Y ≫ passThird Y c = passThird Y c ≫ Y ◁ g) : Slides q (pairMatrix b g) := by
  intro x y z i j k
  obtain ⟨P, hP⟩ : ∃ P : (Y ⊗[R] Y) ⊗[R] Y →ₗ[R] Y ⊗[R] (Y ⊗[R] Y), P = (passThird Y c).hom := ⟨_, rfl⟩
  obtain ⟨G, hG⟩ : ∃ G : Y ⊗[R] (Y ⊗[R] Y) →ₗ[R] Y ⊗[R] (Y ⊗[R] Y), G = (Y ◁ g).hom := ⟨_, rfl⟩
  have p1 : ∀ i j k, P ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k) = ∑ x, ∑ y, ∑ z, ((r : R) * r * braidingPair q x y z i j k) •
      (b x ⊗ₜ[R] (b y ⊗ₜ[R] b z)) := fun i j k => by
    rw [hP]
    refine (passThird_tmul b c i j k).trans ?_
    simp only [hc, Matrix.smul_apply, smul_eq_mul, braidingPair, Finset.mul_sum, mul_mul_mul_comm]
  have g1 : ∀ x i j, G (b x ⊗ₜ[R] (b i ⊗ₜ[R] b j)) =
      ∑ k, ∑ l, pairMatrix b g (k, l) (i, j) • (b x ⊗ₜ[R] (b k ⊗ₜ[R] b l)) := fun x i j => by
    rw [hG]; exact tmul_hom_tmul b g x i j
  have h1 : P ((g ▷ Y).hom ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k)) = G (P ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k)) := by
    rw [hP, hG]; exact congrArg (fun t => t.hom ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k)) h
  rw [hom_tmul_tmul, p1] at h1
  simp only [map_sum, map_smul, p1, g1] at h1
  have h2 := congrArg (fun t => (b.tensorProduct (b.tensorProduct b)).repr t (x, (y, z))) h1
  simp only [map_sum, map_smul, Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply,
    Module.Basis.tensorProduct_repr_tmul_apply, Module.Basis.repr_self, Finsupp.single_apply, smul_eq_mul, mul_ite,
    mul_one, mul_zero] at h2
  refine (r.isUnit.mul r.isUnit).mul_left_cancel ?_
  simp only [Fin.sum_univ_two] at h2 ⊢
  fin_cases x <;> fin_cases y <;> fin_cases z <;>
    simp only [Fin.zero_eta, Fin.mk_one, Fin.isValue, Fin.reduceEq, ↓reduceIte, add_zero, zero_add] at h2 ⊢ <;>
    linear_combination h2

end Matrices

section Transcription

variable {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
variable (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) (b : Module.Basis (Fin 2) R (F.obj X))

/-- The matrix of the image of an endomorphism of `X ⊗ X`. -/
noncomputable def fibreMatrix (f : X ⊗ X ⟶ X ⊗ X) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R :=
  pairMatrix b (fibreEnd F X f)

variable {F X b} {q r : Rˣ}

/-- If the braiding of `X` has the matrix `r • braiding q` and `q⁴ - 1` is not a zero divisor, the image of every
endomorphism of `X ⊗ X` is a combination of the identity and the cup-cap. -/
theorem exists_fibreMatrix_eq (hc : fibreMatrix F X b (β_ X X).hom = (r : R) • braiding q)
    (h4 : (q : R) ^ 4 - 1 ∈ nonZeroDivisors R) (f : X ⊗ X ⟶ X ⊗ X) :
    ∃ s t : R, fibreMatrix F X b f = s • 1 + t • cupCap q⁻¹ :=
  (slides_iff_exists h4).1 (slides_of_natural b hc (fibreEnd_natural F X f))

/-- The image of every endomorphism of `X ⊗ X` commutes with the coaction of every algebra with four elements that
satisfy the relations of quantum `SL₂` with parameter `q⁻¹`. -/
theorem isEnd₂_fibreMatrix (hc : fibreMatrix F X b (β_ X X).hom = (r : R) • braiding q)
    (h4 : (q : R) ^ 4 - 1 ∈ nonZeroDivisors R) (f : X ⊗ X ⟶ X ⊗ X) {H : Type*} [Ring H] [Algebra R H]
    {x y z w : H} (h : Rel q⁻¹ x y z w) : IsEnd₂ (mat x y z w) (fibreMatrix F X b f) := by
  obtain ⟨s, t, e⟩ := exists_fibreMatrix_eq hc h4 f
  rw [e]
  exact ((isEnd₂_one _).smul s).add ((isEnd₂_cupCap h).smul t)

end Transcription

end MathlibExt.QuantumSL2
