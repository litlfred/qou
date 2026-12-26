import MathlibExt.QuantumSL2.NaturalEnd
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basis

/-!
# Endomorphisms of `X ⊗ X` under a monoidal functor to modules

Let `F` be a monoidal functor from a braided category to the modules over a commutative ring `R`, and let `F X` have a
basis with two elements in which the image of the braiding of `X` is a unit multiple of `braiding q`. If `q² - 1` is not
a zero divisor, the image of every endomorphism of `X ⊗ X` is a combination of the identity and the cup-cap
(`exists_fibreCoeff_eq`).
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

/-- The image of an endomorphism of `X ⊗ X` slides past a third factor also for the inverse of the braiding. -/
theorem fibreEnd_natural_inv (F : C ⥤ D) [F.Monoidal] (X : C) (f : X ⊗ X ⟶ X ⊗ X) :
    fibreEnd F X f ▷ F.obj X ≫ passThird (F.obj X) (fibreEnd F X (β_ X X).inv) =
      passThird (F.obj X) (fibreEnd F X (β_ X X).inv) ≫ F.obj X ◁ fibreEnd F X f :=
  @fibreEnd_natural C _ _ (reverseBraiding C) D _ _ F _ X f

theorem fibreEnd_braiding_inv_comp (F : C ⥤ D) [F.Monoidal] (X : C) :
    fibreEnd F X (β_ X X).inv ≫ fibreEnd F X (β_ X X).hom = 𝟙 _ := by
  simp [fibreEnd, ← F.map_comp_assoc]

end Monoidal

section Matrices

open TensorProduct

variable {R : Type u} [CommRing R] {Y : ModuleCat.{u} R} (b : Module.Basis (Fin 2) R Y)

/-- The matrix of an endomorphism of `Y ⊗ Y` in the basis `bᵢ ⊗ bⱼ`. -/
noncomputable def pairCoeff (g : Y ⊗ Y ⟶ Y ⊗ Y) : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R :=
  fun x y => (b.tensorProduct b).repr (g.hom (b.tensorProduct b y)) x

theorem hom_tmul (g : Y ⊗ Y ⟶ Y ⊗ Y) (i j : Fin 2) :
    g.hom (b i ⊗ₜ[R] b j) = ∑ k, ∑ l, pairCoeff b g (k, l) (i, j) • (b k ⊗ₜ[R] b l) := by
  have h := (b.tensorProduct b).sum_repr (g.hom (b i ⊗ₜ[R] b j))
  rw [← h, Fintype.sum_prod_type]
  simp only [pairCoeff, Module.Basis.tensorProduct_apply]

theorem pairCoeff_injective : Function.Injective (pairCoeff b) := fun _ _ h =>
  ModuleCat.hom_ext ((b.tensorProduct b).ext fun y => (b.tensorProduct b).repr.injective
    (Finsupp.ext fun x => congrFun (congrFun h x) y))

theorem tmul_hom_tmul (g : Y ⊗ Y ⟶ Y ⊗ Y) (x i j : Fin 2) : (Y ◁ g).hom (b x ⊗ₜ[R] (b i ⊗ₜ[R] b j)) =
    ∑ k, ∑ l, pairCoeff b g (k, l) (i, j) • (b x ⊗ₜ[R] (b k ⊗ₜ[R] b l) : Y ⊗[R] (Y ⊗[R] Y)) :=
  (congrArg (fun t : Y ⊗[R] Y => (b x ⊗ₜ[R] t : Y ⊗[R] (Y ⊗[R] Y))) (hom_tmul b g i j)).trans (by
    simp only [TensorProduct.tmul_sum, TensorProduct.tmul_smul])

theorem hom_tmul_tmul (g : Y ⊗ Y ⟶ Y ⊗ Y) (i j x : Fin 2) : (g ▷ Y).hom ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b x) =
    ∑ k, ∑ l, pairCoeff b g (k, l) (i, j) • ((b k ⊗ₜ[R] b l) ⊗ₜ[R] b x : (Y ⊗[R] Y) ⊗[R] Y) :=
  (congrArg (fun t : Y ⊗[R] Y => (t ⊗ₜ[R] b x : (Y ⊗[R] Y) ⊗[R] Y)) (hom_tmul b g i j)).trans (by
    simp only [TensorProduct.sum_tmul, ← TensorProduct.smul_tmul'])

theorem passThird_tmul (c : Y ⊗ Y ⟶ Y ⊗ Y) (i j k : Fin 2) :
    (passThird Y c).hom ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k) = ∑ x, ∑ y, ∑ z,
      (∑ m, pairCoeff b c (x, y) (i, m) * pairCoeff b c (m, z) (j, k)) •
        (b x ⊗ₜ[R] (b y ⊗ₜ[R] b z) : Y ⊗[R] (Y ⊗[R] Y)) := by
  obtain ⟨A, hA⟩ : ∃ A : (Y ⊗[R] Y) ⊗[R] Y →ₗ[R] Y ⊗[R] (Y ⊗[R] Y), A = (α_ Y Y Y).hom.hom := ⟨_, rfl⟩
  obtain ⟨L, hL⟩ : ∃ L : Y ⊗[R] (Y ⊗[R] Y) →ₗ[R] Y ⊗[R] (Y ⊗[R] Y),
      L = ((α_ Y Y Y).inv ≫ c ▷ Y ≫ (α_ Y Y Y).hom).hom := ⟨_, rfl⟩
  have e3 : ∀ m z, L (b i ⊗ₜ[R] (b m ⊗ₜ[R] b z)) =
      ∑ x, ∑ y, pairCoeff b c (x, y) (i, m) • (b x ⊗ₜ[R] (b y ⊗ₜ[R] b z)) := fun m z => by
    have e4 : L (b i ⊗ₜ[R] (b m ⊗ₜ[R] b z)) = A ((c ▷ Y).hom ((b i ⊗ₜ[R] b m) ⊗ₜ[R] b z)) := by rw [hL, hA]; rfl
    have e5 : ∀ x y, A ((b x ⊗ₜ[R] b y) ⊗ₜ[R] b z) = b x ⊗ₜ[R] (b y ⊗ₜ[R] b z) := fun _ _ => by rw [hA]; rfl
    rw [e4, hom_tmul_tmul]
    simp only [map_sum, map_smul, e5]
  have e1 : (passThird Y c).hom ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k) = L ((Y ◁ c).hom (b i ⊗ₜ[R] (b j ⊗ₜ[R] b k))) := by
    rw [hL]; rfl
  have e6 : L ((Y ◁ c).hom (b i ⊗ₜ[R] (b j ⊗ₜ[R] b k))) =
      ∑ m, ∑ z, pairCoeff b c (m, z) (j, k) • L (b i ⊗ₜ[R] (b m ⊗ₜ[R] b z)) := by
    have := congrArg L (tmul_hom_tmul b c i j k)
    refine this.trans ?_
    simp only [map_sum, map_smul]
  refine (e1.trans e6).trans ?_
  simp only [e3, Fin.sum_univ_two]
  module

/-- In a basis, sliding past a third strand is a condition on the matrices. -/
theorem natural_iff_slidesFor {c g : Y ⊗ Y ⟶ Y ⊗ Y} :
    g ▷ Y ≫ passThird Y c = passThird Y c ≫ Y ◁ g ↔ SlidesFor (pairCoeff b c) (pairCoeff b g) := by
  obtain ⟨P, hP⟩ : ∃ P : (Y ⊗[R] Y) ⊗[R] Y →ₗ[R] Y ⊗[R] (Y ⊗[R] Y), P = (passThird Y c).hom := ⟨_, rfl⟩
  obtain ⟨G, hG⟩ : ∃ G : Y ⊗[R] (Y ⊗[R] Y) →ₗ[R] Y ⊗[R] (Y ⊗[R] Y), G = (Y ◁ g).hom := ⟨_, rfl⟩
  obtain ⟨H, hH⟩ : ∃ H : (Y ⊗[R] Y) ⊗[R] Y →ₗ[R] (Y ⊗[R] Y) ⊗[R] Y, H = (g ▷ Y).hom := ⟨_, rfl⟩
  have p1 : ∀ i j k, P ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k) = ∑ x, ∑ y, ∑ z,
      (∑ m, pairCoeff b c (x, y) (i, m) * pairCoeff b c (m, z) (j, k)) • (b x ⊗ₜ[R] (b y ⊗ₜ[R] b z)) := fun i j k => by
    rw [hP]; exact passThird_tmul b c i j k
  have g1 : ∀ x i j, G (b x ⊗ₜ[R] (b i ⊗ₜ[R] b j)) =
      ∑ k, ∑ l, pairCoeff b g (k, l) (i, j) • (b x ⊗ₜ[R] (b k ⊗ₜ[R] b l)) := fun x i j => by
    rw [hG]; exact tmul_hom_tmul b g x i j
  have h1 : ∀ i j k, H ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k) =
      ∑ m, ∑ n, pairCoeff b g (m, n) (i, j) • ((b m ⊗ₜ[R] b n) ⊗ₜ[R] b k) := fun i j k => by
    rw [hH]; exact hom_tmul_tmul b g i j k
  have e1 : g ▷ Y ≫ passThird Y c = passThird Y c ≫ Y ◁ g ↔ P ∘ₗ H = G ∘ₗ P := by
    rw [hP, hG, hH]
    exact ⟨fun h => congrArg ModuleCat.Hom.hom h, fun h => ModuleCat.hom_ext h⟩
  have key : ∀ i j k x y z, ((b.tensorProduct (b.tensorProduct b)).repr (P (H ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k))) (x, (y, z)) =
      ∑ m, ∑ n, (∑ s, pairCoeff b c (x, y) (m, s) * pairCoeff b c (s, z) (n, k)) * pairCoeff b g (m, n) (i, j)) ∧
      ((b.tensorProduct (b.tensorProduct b)).repr (G (P ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k))) (x, (y, z)) =
      ∑ m, ∑ n, pairCoeff b g (y, z) (m, n) * ∑ s, pairCoeff b c (x, m) (i, s) * pairCoeff b c (s, n) (j, k)) := by
    intro i j k x y z
    rw [h1, p1]
    simp only [map_sum, map_smul, p1, g1, Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply,
      Module.Basis.tensorProduct_repr_tmul_apply, Module.Basis.repr_self, Finsupp.single_apply, smul_eq_mul, mul_ite,
      mul_one, mul_zero]
    simp only [Fin.sum_univ_two]
    constructor <;> fin_cases x <;> fin_cases y <;> fin_cases z <;>
      simp only [Fin.zero_eta, Fin.mk_one, Fin.isValue, Fin.reduceEq, ↓reduceIte, add_zero, zero_add] <;> ring
  rw [e1]
  constructor
  · intro h x y z i j k
    rw [← (key i j k x y z).1, ← (key i j k x y z).2]
    exact congrArg (fun t => (b.tensorProduct (b.tensorProduct b)).repr t (x, (y, z)))
      (LinearMap.congr_fun h ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k))
  · intro h
    refine ((b.tensorProduct b).tensorProduct b).ext fun ⟨⟨i, j⟩, k⟩ => (b.tensorProduct (b.tensorProduct b)).repr.injective
      (Finsupp.ext fun ⟨x, y, z⟩ => ?_)
    rw [Module.Basis.tensorProduct_apply, Module.Basis.tensorProduct_apply]
    exact ((key i j k x y z).1.trans (h x y z i j k)).trans (key i j k x y z).2.symm

/-- Every matrix is the matrix of an endomorphism. -/
theorem pairCoeff_surjective : Function.Surjective (pairCoeff b) := fun C => by
  let bb := b.tensorProduct b
  refine ⟨ModuleCat.ofHom (bb.constr R fun y => ∑ x, C x y • bb x), ?_⟩
  funext x y
  have h : bb.constr R (fun y => ∑ x, C x y • bb x) (bb y) = ∑ x, C x y • bb x := bb.constr_basis R _ y
  refine (congrArg (fun t => bb.repr t x) h).trans ?_
  simp [Finsupp.single_apply]

theorem pairCoeff_smul_one_add (x y : R) (c : Y ⊗ Y ⟶ Y ⊗ Y) :
    pairCoeff b (x • 𝟙 _ + y • c) = x • idEntry + y • pairCoeff b c := by
  obtain ⟨c', hc'⟩ : ∃ c' : Y ⊗[R] Y →ₗ[R] Y ⊗[R] Y, c' = c.hom := ⟨_, rfl⟩
  funext i j
  have h : (x • 𝟙 (Y ⊗ Y) + y • c).hom (b.tensorProduct b j) =
      (x • b.tensorProduct b j + y • c' (b.tensorProduct b j) : Y ⊗[R] Y) := by rw [hc']; rfl
  have h' : pairCoeff b c i j = (b.tensorProduct b).repr (c' (b.tensorProduct b j)) i := by rw [hc']; rfl
  refine (congrArg (fun t => (b.tensorProduct b).repr t i) h).trans ?_
  rw [Pi.add_apply, Pi.add_apply, Pi.smul_apply, Pi.smul_apply, Pi.smul_apply, Pi.smul_apply, h', map_add, map_smul, map_smul,
    Module.Basis.repr_self, Finsupp.add_apply, Finsupp.smul_apply, Finsupp.smul_apply, Finsupp.single_apply, idEntry]
  simp only [eq_comm]

theorem pairCoeff_comp (g h : Y ⊗ Y ⟶ Y ⊗ Y) (x y : Fin 2 × Fin 2) :
    pairCoeff b (g ≫ h) x y = ∑ z, pairCoeff b h x z * pairCoeff b g z y := by
  obtain ⟨g', hg⟩ : ∃ g' : Y ⊗[R] Y →ₗ[R] Y ⊗[R] Y, g' = g.hom := ⟨_, rfl⟩
  obtain ⟨h', hh⟩ : ∃ h' : Y ⊗[R] Y →ₗ[R] Y ⊗[R] Y, h' = h.hom := ⟨_, rfl⟩
  have e1 : pairCoeff b (g ≫ h) x y = (b.tensorProduct b).repr (h' (g' (b.tensorProduct b y))) x := by rw [hg, hh]; rfl
  have e2 : ∀ x z, pairCoeff b h x z = (b.tensorProduct b).repr (h' (b.tensorProduct b z)) x := fun x z => by rw [hh]; rfl
  have e3 : ∀ z, pairCoeff b g z y = (b.tensorProduct b).repr (g' (b.tensorProduct b y)) z := fun z => by rw [hg]; rfl
  rw [e1, ← (b.tensorProduct b).sum_repr (g' (b.tensorProduct b y))]
  simp only [map_sum, map_smul, Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply, smul_eq_mul, e2, e3, mul_comm]

/-- If `c` has the matrix `r • braiding q`, its inverse has the matrix `r⁻¹ • braidingInv q`. -/
theorem pairCoeff_inv {q r : Rˣ} {c c' : Y ⊗ Y ⟶ Y ⊗ Y} (hc : pairCoeff b c = (r : R) • braiding q) (h : c' ≫ c = 𝟙 _) :
    pairCoeff b c' = ((r⁻¹ : Rˣ) : R) • braidingInv q := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hr : (r : R) * ((r⁻¹ : Rˣ) : R) = 1 := r.mul_inv
  obtain ⟨n, hn⟩ := pairCoeff_surjective b (((r⁻¹ : Rˣ) : R) • braidingInv q)
  have h1 : c ≫ n = 𝟙 _ := pairCoeff_injective b (by
    have e : pairCoeff b (𝟙 (Y ⊗ Y)) = idEntry := by simpa using pairCoeff_smul_one_add b 1 0 (𝟙 (Y ⊗ Y))
    rw [e]
    funext ⟨i, j⟩ ⟨k, l⟩
    rw [pairCoeff_comp, hn, hc, Fintype.sum_prod_type]
    simp only [braidingInv, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, braiding_apply, Fin.sum_univ_two, idEntry]
    fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;> simp <;> grind)
  rw [← hn, ← Category.id_comp n, ← h, Category.assoc, h1, Category.comp_id]

theorem slidesFor_of_smul {r : Rˣ} {C Φ : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R} (h : SlidesFor ((r : R) • C) Φ) :
    SlidesFor C Φ := fun x y z i j k => by
  refine (r.isUnit.mul r.isUnit).mul_left_cancel ?_
  have := h x y z i j k
  simp only [Pi.smul_apply, smul_eq_mul, Fin.sum_univ_two] at this ⊢
  linear_combination this

end Matrices

section Transcription

variable {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
variable (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) (b : Module.Basis (Fin 2) R (F.obj X))

/-- The matrix of the image of an endomorphism of `X ⊗ X`. -/
noncomputable def fibreCoeff (f : X ⊗ X ⟶ X ⊗ X) : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R :=
  pairCoeff b (fibreEnd F X f)

variable {F X b} {q r : Rˣ}

/-- If the braiding of `X` has the matrix `r • braiding q` and `q² - 1` is not a zero divisor, the image of every
endomorphism of `X ⊗ X` is a combination of the identity and the cup-cap. -/
theorem exists_fibreCoeff_eq (hc : fibreCoeff F X b (β_ X X).hom = (r : R) • braiding q)
    (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) (f : X ⊗ X ⟶ X ⊗ X) :
    ∃ s t : R, fibreCoeff F X b f = s • idEntry + t • cupCap q⁻¹ := by
  have h := (natural_iff_slidesFor b).1 (fibreEnd_natural F X f)
  have h' := (natural_iff_slidesFor b).1 (fibreEnd_natural_inv F X f)
  rw [show pairCoeff b (fibreEnd F X (β_ X X).hom) = _ from hc] at h
  rw [pairCoeff_inv b hc (fibreEnd_braiding_inv_comp F X)] at h'
  exact exists_of_slides h2 (slidesFor_of_smul h) (slidesFor_of_smul h')

/-- The image of every endomorphism of `X ⊗ X` commutes with the coaction of every algebra with four elements that
satisfy the relations of quantum `SL₂` with parameter `q⁻¹`. -/
theorem isEnd₂_fibreCoeff (hc : fibreCoeff F X b (β_ X X).hom = (r : R) • braiding q)
    (h2 : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) (f : X ⊗ X ⟶ X ⊗ X) {H : Type*} [Ring H] [Algebra R H]
    {x y z w : H} (h : Rel q⁻¹ x y z w) : IsEnd₂ (mat x y z w) (fibreCoeff F X b f) := by
  obtain ⟨s, t, e⟩ := exists_fibreCoeff_eq hc h2 f
  rw [e]
  exact ((isEnd₂_one _).smul s).add ((isEnd₂_cupCap h).smul t)

end Transcription

end MathlibExt.QuantumSL2
