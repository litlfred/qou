import QOU.StandardModel.PhotonPassage
import Mathlib.CategoryTheory.Linear.FunctorCategory
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.CategoryTheory.Reassoc

/-!
# The photon is natural

`C` is a braided category, linear over a commutative ring `R`. The functor `tripod` sends a particle
`X` to three copies `X ⊗ (X ⊗ X)`. The two exchanges of neighbouring copies are natural
automorphisms `s₀`, `s₁` of `tripod`, and so is the vertex `s₀ ≫ s₁⁻¹`. A photon is a natural
transformation of `tripod`: a weighted sum of `1`, `s₀`, `s₁⁻¹` and the vertex, up to a unit and
conjugation by braids. With colour weights `φ` it is `1 + φ₀ s₀ + φ₁ s₁ + φ₀₁ (s₀ ≫ s₁⁻¹)`.

* `photon_natural`: every process `g : X ⟶ X'` commutes with the photon.
* `vertex_app`: the component of the vertex is the mixed passage of `PhotonPassage`.
* `mixed`, `Photon`: the space of passages with free weights, and the photons: its points up to a
  unit and conjugation by braids. No relation on the exchange is assumed.
* `photon_app_eq_mixed`: the colour weights are a chart of that space, on a particle whose
  exchange satisfies `β - β⁻¹ = h`.
* `mixed_functor`, `photon_functor`: a linear braided functor carries a passage to the passage with
  the same weights, and the photon with weights `φ` to the photon with weights `φ`.
* `braid`: `s₀ s₁ s₀ = s₁ s₀ s₁`.

Compositions are written in the order in which they happen: `s₀ ≫ s₁⁻¹` is `s₀` first.

-- Ref: [joyal1993] braided tensor categories
-- Ref: [leitner2026] def:photon, def:photon-chart
-/

set_option autoImplicit false

namespace QOU.StandardModel.PhotonNatural

open CategoryTheory MonoidalCategory BraidedCategory

universe w v v' u u'

variable {R : Type w} [CommRing R]
variable (C : Type u) [Category.{v} C] [MonoidalCategory C]

/-- Three copies of a particle. -/
@[simps]
def tripod : C ⥤ C where
  obj X := X ⊗ (X ⊗ X)
  map g := g ⊗ₘ (g ⊗ₘ g)

variable [BraidedCategory C]

/-- The exchange of the first two copies. -/
@[simps!]
def s₀ : tripod C ≅ tripod C :=
  NatIso.ofComponents (fun X => (α_ X X X).symm ≪≫ whiskerRightIso (β_ X X) X ≪≫ α_ X X X) (by
    intro X Y g
    change (g ⊗ₘ (g ⊗ₘ g)) ≫ ((α_ Y Y Y).symm ≪≫ whiskerRightIso (β_ Y Y) Y ≪≫ α_ Y Y Y).hom =
      ((α_ X X X).symm ≪≫ whiskerRightIso (β_ X X) X ≪≫ α_ X X X).hom ≫ (g ⊗ₘ (g ⊗ₘ g))
    simp only [Iso.trans_hom, Iso.symm_hom, whiskerRightIso_hom,
      Category.assoc, associator_inv_naturality_assoc]
    rw [← tensorHom_id, ← tensorHom_id, tensorHom_comp_tensorHom_assoc,
      braiding_naturality, Category.comp_id, ← associator_naturality,
      tensorHom_comp_tensorHom_assoc, Category.id_comp])

/-- The exchange of the last two copies. -/
@[simps!]
def s₁ : tripod C ≅ tripod C :=
  NatIso.ofComponents (fun X => whiskerLeftIso X (β_ X X)) (by
    intro X Y g
    change (g ⊗ₘ (g ⊗ₘ g)) ≫ (whiskerLeftIso Y (β_ Y Y)).hom =
      (whiskerLeftIso X (β_ X X)).hom ≫ (g ⊗ₘ (g ⊗ₘ g))
    simp only [whiskerLeftIso_hom]
    rw [← id_tensorHom, ← id_tensorHom, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom,
      braiding_naturality, Category.comp_id, Category.id_comp])

/-- The braid relation. -/
theorem braid : (s₀ C).hom ≫ (s₁ C).hom ≫ (s₀ C).hom = (s₁ C).hom ≫ (s₀ C).hom ≫ (s₁ C).hom := by
  ext X
  have := yang_baxter X X X
  change (((α_ X X X).inv ≫ (β_ X X).hom ▷ X ≫ (α_ X X X).hom) ≫
      (X ◁ (β_ X X).hom) ≫ ((α_ X X X).inv ≫ (β_ X X).hom ▷ X ≫ (α_ X X X).hom)) =
    ((X ◁ (β_ X X).hom) ≫ ((α_ X X X).inv ≫ (β_ X X).hom ▷ X ≫ (α_ X X X).hom) ≫ (X ◁ (β_ X X).hom))
  simpa only [Category.assoc] using this

/-- The vertex: the first exchange, then the inverse of the second. -/
def vertex : tripod C ⟶ tripod C := (s₀ C).hom ≫ (s₁ C).inv

/-- **The vertex is the mixed passage** of a particle between the two members of a pair. -/
theorem vertex_app (X : C) :
    (vertex C).app X = PhotonPassage.vertex X X X ≫ (α_ X X X).hom := by
  change ((α_ X X X).inv ≫ (β_ X X).hom ▷ X ≫ (α_ X X X).hom) ≫ X ◁ (β_ X X).inv =
    PhotonPassage.vertex X X X ≫ (α_ X X X).hom
  simp only [PhotonPassage.vertex, PhotonPassage.pass, Category.assoc, Iso.inv_hom_id, Category.comp_id]

variable [Preadditive C] [Linear R C]

/-- **The passage** with weights `x₀, x₁, x₂, x₃`. -/
def passage (x₀ x₁ x₂ x₃ : R) : tripod C ⟶ tripod C :=
  x₀ • 𝟙 (tripod C) + x₁ • (s₀ C).hom + x₂ • (s₁ C).hom + x₃ • vertex C

/-- **The photon** with colour weights `φ₀, φ₁, φ₀₁`: the passage in which "nothing happens" has
weight `1`. -/
def photon (φ₀ φ₁ φ₀₁ : R) : tripod C ⟶ tripod C := passage C 1 φ₀ φ₁ φ₀₁

/-- **The photon is natural in the particle.** -/
theorem photon_natural (φ₀ φ₁ φ₀₁ : R) {X X' : C} (g : X ⟶ X') :
    (g ⊗ₘ (g ⊗ₘ g)) ≫ (photon C φ₀ φ₁ φ₀₁).app X'
      = (photon C φ₀ φ₁ φ₀₁).app X ≫ (g ⊗ₘ (g ⊗ₘ g)) :=
  (photon C φ₀ φ₁ φ₀₁).naturality g

/-- **The space of passages.** A particle meets the two members of a pair, one from each side. The
first exchange gives the outcomes `1, s₀`, the second gives `1, s₁⁻¹`; `M i j` is the weight of
`s₀ ^ i ≫ s₁ ^ (-j)`. No relation on the exchange is assumed. -/
def mixed (M : Fin 2 → Fin 2 → R) : tripod C ⟶ tripod C :=
  M 0 0 • 𝟙 (tripod C) + M 1 0 • (s₀ C).hom + M 0 1 • (s₁ C).inv + M 1 1 • vertex C

/-- One step: outcome `a` at the first exchange, then outcome `b` at the second. -/
theorem mixed_step (a b : Fin 2 → R) :
    mixed C (fun i j => a i * b j)
      = (a 0 • 𝟙 (tripod C) + a 1 • (s₀ C).hom) ≫ (b 0 • 𝟙 (tripod C) + b 1 • (s₁ C).inv) := by
  simp only [mixed, vertex, Preadditive.add_comp, Preadditive.comp_add,
    Linear.smul_comp, Linear.comp_smul, Category.id_comp, Category.comp_id, smul_smul, smul_add]
  simp only [mul_comm (b _)]
  abel

/-- **The chart.** On a particle `X` whose exchange and inverse exchange differ by `h`, the photon
with colour weights `φ` is the passage with weights `1 + h φ₁, φ₀, φ₁, φ₀₁`. -/
theorem photon_app_eq_mixed (h φ₀ φ₁ φ₀₁ : R) (X : C) (hs : (s₁ C).hom.app X
      = (s₁ C).inv.app X + h • 𝟙 ((tripod C).obj X)) :
    (photon C φ₀ φ₁ φ₀₁).app X = (mixed C ![![1 + h * φ₁, φ₁], ![φ₀, φ₀₁]]).app X := by
  simp only [photon, passage, mixed, NatTrans.app_add, NatTrans.app_smul, NatTrans.id_app, hs]
  change _ = (1 + h * φ₁) • 𝟙 _ + φ₀ • (s₀ C).hom.app X + φ₁ • (s₁ C).inv.app X
    + φ₀₁ • (vertex C).app X
  simp only [smul_add, add_smul, smul_smul, one_smul, mul_comm h φ₁]
  abel

/-- The braids of three copies: the group generated by the two exchanges. -/
def braids : Subgroup (Aut (tripod C)) := Subgroup.closure {Aut.of (s₀ C), Aut.of (s₁ C)}

/-- A passage whose weights generate the unit ideal: a point of the projective space of passages. -/
def IsPassage (x : tripod C ⟶ tripod C) : Prop :=
  ∃ M N : Fin 2 → Fin 2 → R, ∑ i, ∑ j, M i j * N i j = 1 ∧ x = mixed C M

/-- Two operators on three copies are the same photon when a braid and a unit take one to the
other. -/
def Same (x y : tripod C ⟶ tripod C) : Prop :=
  ∃ u ∈ braids C, ∃ r : Rˣ, y = (r : R) • (u.asIso.inv ≫ x ≫ u.asIso.hom)

theorem same_equivalence : Equivalence (Same (R := R) C) where
  refl x := ⟨1, Subgroup.one_mem _, 1, by
    rw [Units.val_one, one_smul]; exact ((Category.id_comp _).trans (Category.comp_id _)).symm⟩
  symm := by
    rintro x y ⟨u, hu, r, rfl⟩
    refine ⟨u⁻¹, Subgroup.inv_mem _ hu, r⁻¹, ?_⟩
    change _ = ((r⁻¹ : Rˣ) : R) • (u.asIso.hom ≫ _ ≫ u.asIso.inv)
    simp [smul_smul]
  trans := by
    rintro x y z ⟨u, hu, r, rfl⟩ ⟨v, hv, t, rfl⟩
    refine ⟨v * u, Subgroup.mul_mem _ hv hu, t * r, ?_⟩
    change _ = _ • ((v.asIso.inv ≫ u.asIso.inv) ≫ _ ≫ (u.asIso.hom ≫ v.asIso.hom))
    simp [smul_smul]

variable (R) in
/-- **The photons**: the points of the space of passages, up to conjugation by braids. -/
def Photon : Type _ :=
  Quot fun x y : {x : tripod C ⟶ tripod C // IsPassage (R := R) C x} => Same (R := R) C x.1 y.1

/-- Two passages give the same photon exactly when a braid and a unit take one to the other. -/
theorem photon_eq_iff (x y : {x : tripod C ⟶ tripod C // IsPassage (R := R) C x}) :
    (Quot.mk _ x : Photon R C) = Quot.mk _ y ↔ Same (R := R) C x.1 y.1 :=
  Equivalence.quot_mk_eq_iff ((same_equivalence (R := R) C).comap Subtype.val) x y

omit [Preadditive C] in
theorem half_twist_conj₀ :
    (s₀ C ≪≫ s₁ C ≪≫ s₀ C).inv ≫ (s₀ C).hom ≫ (s₀ C ≪≫ s₁ C ≪≫ s₀ C).hom = (s₁ C).hom := by
  rw [Iso.inv_comp_eq]
  simp only [Iso.trans_hom, Category.assoc]
  rw [braid]

omit [Preadditive C] in
theorem half_twist_conj₁ :
    (s₀ C ≪≫ s₁ C ≪≫ s₀ C).inv ≫ (s₁ C).hom ≫ (s₀ C ≪≫ s₁ C ≪≫ s₀ C).hom = (s₀ C).hom := by
  rw [Iso.inv_comp_eq]
  simp only [Iso.trans_hom, Category.assoc]
  exact (reassoc_of% braid C) (s₀ C).hom |>.symm

/-- Conjugation by the half twist `s₀ s₁ s₀` takes the weights `(φ₀, φ₁, 0)` to `(φ₁, φ₀, 0)`. No
relation on the exchange is assumed. -/
theorem half_twist_photon (φ₀ φ₁ : R) :
    (s₀ C ≪≫ s₁ C ≪≫ s₀ C).inv ≫ photon C φ₀ φ₁ 0 ≫ (s₀ C ≪≫ s₁ C ≪≫ s₀ C).hom
      = photon C φ₁ φ₀ 0 := by
  have h₀ := half_twist_conj₀ C
  have h₁ := half_twist_conj₁ C
  generalize s₀ C ≪≫ s₁ C ≪≫ s₀ C = D at h₀ h₁ ⊢
  simp only [photon, passage, one_smul, zero_smul, add_zero, Preadditive.add_comp,
    Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Category.id_comp, Iso.inv_hom_id,
    h₀, h₁]
  abel

/-- The photons with colour weights `(φ₀, φ₁, 0)` and `(φ₁, φ₀, 0)` are the same. -/
theorem same_swap (φ₀ φ₁ : R) : Same (R := R) C (photon C φ₀ φ₁ 0) (photon C φ₁ φ₀ 0) := by
  have h₀ : Aut.of (s₀ C) ∈ braids C := Subgroup.subset_closure (Or.inl rfl)
  have h₁ : Aut.of (s₁ C) ∈ braids C := Subgroup.subset_closure (Or.inr rfl)
  refine ⟨_, Subgroup.mul_mem _ (Subgroup.mul_mem _ h₀ h₁) h₀, 1, ?_⟩
  rw [Units.val_one, one_smul]
  exact (half_twist_photon C φ₀ φ₁).symm

section Functor

variable {C}
variable {D : Type u'} [Category.{v'} D] [MonoidalCategory D] [BraidedCategory D]
variable [Preadditive D] [Linear R D]
variable (F : C ⥤ D) [F.Braided]

open Functor.LaxMonoidal Functor.OplaxMonoidal Functor.Monoidal

/-- The comparison of three copies of `F X` with `F` of three copies of `X`. -/
def compare (X : C) : (tripod D).obj (F.obj X) ⟶ F.obj ((tripod C).obj X) :=
  F.obj X ◁ μ F X X ≫ μ F X (X ⊗ X)

instance (X : C) : IsIso (compare F X) := by
  change IsIso (F.obj X ◁ μ F X X ≫ μ F X (X ⊗ X))
  infer_instance

omit [Preadditive C] [Preadditive D] in
theorem s₀_functor (X : C) :
    (s₀ D).hom.app (F.obj X) ≫ compare F X = compare F X ≫ F.map ((s₀ C).hom.app X) := by
  have ha : (F.obj X ◁ μ F X X ≫ μ F X (X ⊗ X)) =
      (α_ (F.obj X) (F.obj X) (F.obj X)).inv ≫ μ F X X ▷ F.obj X
      ≫ μ F (X ⊗ X) X ≫ F.map (α_ X X X).hom := by
    rw [Functor.LaxMonoidal.associativity, Iso.inv_hom_id_assoc]
  have hb : (β_ (F.obj X) (F.obj X)).hom ≫ μ F X X = μ F X X ≫ F.map (β_ X X).hom :=
    (Functor.LaxBraided.braided (F := F) X X).symm
  have hn : F.map (β_ X X).hom ▷ F.obj X ≫ μ F (X ⊗ X) X
      = μ F (X ⊗ X) X ≫ F.map ((β_ X X).hom ▷ X) := μ_natural_left F _ _
  change ((α_ (F.obj X) (F.obj X) (F.obj X)).inv ≫ (β_ (F.obj X) (F.obj X)).hom ▷ F.obj X ≫
      (α_ (F.obj X) (F.obj X) (F.obj X)).hom) ≫ (F.obj X ◁ μ F X X ≫ μ F X (X ⊗ X)) =
    (F.obj X ◁ μ F X X ≫ μ F X (X ⊗ X)) ≫
      F.map ((α_ X X X).inv ≫ (β_ X X).hom ▷ X ≫ (α_ X X X).hom)
  rw [ha]
  simp only [Category.assoc, Iso.hom_inv_id_assoc, F.map_comp]
  rw [← comp_whiskerRight_assoc, hb, comp_whiskerRight_assoc, reassoc_of% hn,
    ← F.map_comp_assoc (α_ X X X).hom, Iso.hom_inv_id, F.map_id, Category.id_comp]

omit [Preadditive C] [Preadditive D] in
theorem s₁_functor (X : C) :
    (s₁ D).hom.app (F.obj X) ≫ compare F X = compare F X ≫ F.map ((s₁ C).hom.app X) := by
  change (F.obj X ◁ (β_ (F.obj X) (F.obj X)).hom) ≫ (F.obj X ◁ μ F X X ≫ μ F X (X ⊗ X)) =
    (F.obj X ◁ μ F X X ≫ μ F X (X ⊗ X)) ≫ F.map (X ◁ (β_ X X).hom)
  simp only [Category.assoc]
  have hb : (β_ (F.obj X) (F.obj X)).hom ≫ μ F X X = μ F X X ≫ F.map (β_ X X).hom :=
    (Functor.LaxBraided.braided (F := F) X X).symm
  rw [← μ_natural_right, ← whiskerLeft_comp_assoc, ← whiskerLeft_comp_assoc, hb]

omit [Preadditive C] [Preadditive D] in
theorem s₁_inv_functor (X : C) :
    (s₁ D).inv.app (F.obj X) ≫ compare F X = compare F X ≫ F.map ((s₁ C).inv.app X) := by
  have h := s₁_functor F X
  have e : (s₁ D).inv.app (F.obj X) ≫ (s₁ D).hom.app (F.obj X) = 𝟙 _ := Iso.inv_hom_id_app (s₁ D) (F.obj X)
  have e' : F.map ((s₁ C).hom.app X) ≫ F.map ((s₁ C).inv.app X) = 𝟙 _ := by
    rw [← F.map_comp, Iso.hom_inv_id_app, F.map_id]
  calc _ = (s₁ D).inv.app (F.obj X) ≫ (compare F X ≫ F.map ((s₁ C).hom.app X))
        ≫ F.map ((s₁ C).inv.app X) := by rw [Category.assoc, e', Category.comp_id]
    _ = _ := by rw [← h, Category.assoc, reassoc_of% e]

/-- **A linear braided functor carries the photon along, with the same weights.** -/
theorem passage_functor [F.Additive] [F.Linear R] (x₀ x₁ x₂ x₃ : R) (X : C) :
    (passage D x₀ x₁ x₂ x₃).app (F.obj X) ≫ compare F X
      = compare F X ≫ F.map ((passage C x₀ x₁ x₂ x₃).app X) := by
  have hv : (vertex D).app (F.obj X) ≫ compare F X = compare F X ≫ F.map ((vertex C).app X) := by
    simp only [vertex, NatTrans.comp_app, Category.assoc, F.map_comp]
    rw [s₁_inv_functor, ← Category.assoc, s₀_functor, Category.assoc]
  simp only [passage, NatTrans.app_add, NatTrans.app_smul, NatTrans.id_app]
  rw [Functor.map_add, Functor.map_add, Functor.map_add, Functor.map_smul, Functor.map_smul,
    Functor.map_smul, Functor.map_smul, CategoryTheory.Functor.map_id]
  simp only [Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul,
    Category.id_comp, Category.comp_id, s₀_functor, s₁_functor, hv]

theorem mixed_functor [F.Additive] [F.Linear R] (M : Fin 2 → Fin 2 → R) (X : C) :
    (mixed D M).app (F.obj X) ≫ compare F X = compare F X ≫ F.map ((mixed C M).app X) := by
  have hv : (vertex D).app (F.obj X) ≫ compare F X = compare F X ≫ F.map ((vertex C).app X) := by
    simp only [vertex, NatTrans.comp_app, Category.assoc, F.map_comp]
    rw [s₁_inv_functor, ← Category.assoc, s₀_functor, Category.assoc]
  simp only [mixed, NatTrans.app_add, NatTrans.app_smul, NatTrans.id_app]
  rw [Functor.map_add, Functor.map_add, Functor.map_add, Functor.map_smul, Functor.map_smul,
    Functor.map_smul, Functor.map_smul, CategoryTheory.Functor.map_id]
  simp only [Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul,
    Category.id_comp, Category.comp_id, s₀_functor, s₁_inv_functor, hv]

theorem photon_functor [F.Additive] [F.Linear R] (φ₀ φ₁ φ₀₁ : R) (X : C) :
    (photon D φ₀ φ₁ φ₀₁).app (F.obj X) ≫ compare F X
      = compare F X ≫ F.map ((photon C φ₀ φ₁ φ₀₁).app X) :=
  passage_functor F 1 φ₀ φ₁ φ₀₁ X

end Functor

end QOU.StandardModel.PhotonNatural
