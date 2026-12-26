import HeckeTemperleyLieb.TLRectBraided
import Mathlib.CategoryTheory.Idempotents.Karoubi

/-!
# The Karoubi envelope of a braided monoidal category is braided monoidal (M10, part 3)

Mathlib has the Karoubi envelope `Karoubi C` (idempotent completion) but no monoidal structure on
it. This file builds one for every monoidal category `C`, and a braiding for every braided `C`,
and then specialises to the Temperley–Lieb category with the Kauffman braiding
(`TLRectBraided.lean`). The objects of `Karoubi (TLCat K δ)` are the pairs `(n, e)` with `e` an
idempotent on `n` strands, e.g. a Jones–Wenzl projector; so the result says that the summands cut
out by such projectors can be tensored and braided, the setting of the `U_q(sl₂)` fusion rules.

## The construction, and why it works

* `(X, e) ⊗ (Y, f) = (X ⊗ Y, e ⊗ f)`: `e ⊗ f` is idempotent by the interchange law.
* A morphism of `Karoubi C` is a morphism `g` of `C` with `g = e ≫ g ≫ e'`; tensor products of
  such morphisms are tensor products in `C` (`tensHom`).
* The unit is `(𝟙_ C, 𝟙)`.
* Each structure morphism (associator, unitors, braiding) is the structure morphism of `C`
  followed by the idempotent of its target: `α ≫ (e ⊗ (f ⊗ g))`, `λ ≫ e`, `β ≫ (f ⊗ e)`. It is a
  morphism of `Karoubi C` because the structure morphisms of `C` are natural, so they commute
  with the idempotents; its inverse is the inverse structure morphism followed by the other
  idempotent.
* The coherence axioms (pentagon, triangle, the two hexagons) reduce, after pushing every
  idempotent to the right end by naturality and absorbing repeated idempotents, to the same
  axioms in `C`. No symmetry is used: the braiding of `Karoubi C` is symmetric exactly when that
  of `C` is on the summands, and for the Kauffman braiding it is not (`karoubi_braiding_sq_ne_id`).

## Main statements

* `KaroubiBraided.monoidal : MonoidalCategory (Karoubi C)` for `[MonoidalCategory C]`, with the
  `@[simp]` descriptions `tensor_X`, `tensor_p`, `whiskerLeft_f`, `whiskerRight_f`,
  `tensorHom_f`, `associator_hom_f`, `leftUnitor_hom_f`, … .
* `KaroubiBraided.braided : BraidedCategory (Karoubi C)` for `[BraidedCategory C]`, with
  `braiding_hom_f : (β_ P Q).hom.f = (β_ P.X Q.X).hom ≫ (Q.p ⊗ₘ P.p)`.
* `toKaroubi_tensorObj`, `toKaroubi_braiding`: the inclusion `C ⥤ Karoubi C` is strictly
  monoidal on objects and carries the braiding of `C` to the braiding of `Karoubi C`.
* `karoubiKaufBraided A hδ : BraidedCategory (Karoubi (TLCat K δ))`, the Kauffman braiding on
  the Karoubi envelope of the Temperley–Lieb category, for a unit `A` with `δ = −(A² + A⁻²)`.
* Non-vacuity over `ℚ` at `A = 2`: the square of the braiding on one strand is not the identity
  in `Karoubi (TLCat ℚ δ)` (`karoubi_braiding_sq_ne_id`).

## Not proved here

* Rigidity, a pivotal or ribbon structure on `Karoubi (TLCat K δ)`.
* Monoidality and braiding of the fibre functor and of the Karoubi equivalence with comodules:
  `TLRectFibreBraided.lean`.

No `sorry`, no axiom, no `native_decide`.

-- Ref: [kassel1995] C. Kassel, *Quantum Groups*, Springer GTM 155 (1995), ch. XIII;
-- [etingof-gelaki-nikshych-ostrik2015] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik,
-- *Tensor Categories*, AMS (2015), §4.1 (Karoubian envelope of a tensor category).
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.KaroubiBraided

open CategoryTheory CategoryTheory.Idempotents MonoidalCategory

-- Lean v4.32: restore the pre-v4.32 defeq behaviour for definitional synonyms inside
-- `simp`/`rw` (Mathlib idiom).
set_option backward.isDefEq.respectTransparency false

section Generic

variable {C : Type*} [Category C] [MonoidalCategory C]

/-- The tensor product of two summands: `(X, e) ⊗ (Y, f) = (X ⊗ Y, e ⊗ f)`. The tensor product of
two idempotents is idempotent by the interchange law. -/
@[simps]
def tensObj (P Q : Karoubi C) : Karoubi C :=
  ⟨P.X ⊗ Q.X, P.p ⊗ₘ Q.p, by rw [tensorHom_comp_tensorHom, P.idem, Q.idem]⟩

/-- The tensor product of morphisms of summands is their tensor product in `C`; it is compatible
with the idempotents because each factor is. -/
@[simps]
def tensHom {P P' Q Q' : Karoubi C} (f : P ⟶ P') (g : Q ⟶ Q') : tensObj P Q ⟶ tensObj P' Q' :=
  ⟨f.f ⊗ₘ g.f, by simp [tensorHom_comp_tensorHom]⟩

/-- The associator of summands: the associator of `C` followed by the target idempotent. It is
a morphism of summands because the associator of `C` is natural, so it commutes with `e ⊗ f ⊗ g`. -/
@[simps]
def assocHom (P Q R : Karoubi C) : tensObj (tensObj P Q) R ⟶ tensObj P (tensObj Q R) :=
  ⟨(α_ P.X Q.X R.X).hom ≫ (P.p ⊗ₘ (Q.p ⊗ₘ R.p)), by
    simp only [tensObj_X, tensObj_p, Category.assoc]
    rw [associator_naturality_assoc]
    simp [tensorHom_comp_tensorHom]⟩

/-- The inverse associator of summands, built the same way from the inverse associator of `C`. -/
@[simps]
def assocInv (P Q R : Karoubi C) : tensObj P (tensObj Q R) ⟶ tensObj (tensObj P Q) R :=
  ⟨(α_ P.X Q.X R.X).inv ≫ ((P.p ⊗ₘ Q.p) ⊗ₘ R.p), by
    simp only [tensObj_X, tensObj_p, Category.assoc]
    rw [associator_inv_naturality_assoc]
    simp [tensorHom_comp_tensorHom]⟩

/-- The unit summand: the unit of `C` with the identity idempotent. -/
def tensUnit : Karoubi C := (toKaroubi C).obj (𝟙_ C)

@[simp] theorem tensUnit_X : (tensUnit : Karoubi C).X = 𝟙_ C := rfl
@[simp] theorem tensUnit_p : (tensUnit : Karoubi C).p = 𝟙 (𝟙_ C) := rfl

/-- The left unitor of a summand, followed by its idempotent. -/
@[simps]
def lHom (P : Karoubi C) : tensObj tensUnit P ⟶ P :=
  ⟨(λ_ P.X).hom ≫ P.p, by simp⟩
/-- The inverse left unitor of a summand, preceded by its idempotent. -/
@[simps]
def lInv (P : Karoubi C) : P ⟶ tensObj tensUnit P :=
  ⟨P.p ≫ (λ_ P.X).inv, by simp⟩
/-- The right unitor of a summand, followed by its idempotent. -/
@[simps]
def rHom (P : Karoubi C) : tensObj P tensUnit ⟶ P :=
  ⟨(ρ_ P.X).hom ≫ P.p, by simp⟩
/-- The inverse right unitor of a summand, preceded by its idempotent. -/
@[simps]
def rInv (P : Karoubi C) : P ⟶ tensObj P tensUnit :=
  ⟨P.p ≫ (ρ_ P.X).inv, by simp⟩

/-- Split a composite in the left factor of a tensor product: used to separate a structure
morphism of `C` from the idempotent that follows it. -/
theorem comp_tensorHom {X Y Z W W' : C} (a : X ⟶ Y) (b : Y ⟶ Z) (c : W ⟶ W') :
    (a ≫ b) ⊗ₘ c = (a ⊗ₘ 𝟙 W) ≫ (b ⊗ₘ c) := by
  rw [tensorHom_comp_tensorHom, Category.id_comp]

/-- Split a composite in the right factor of a tensor product. -/
theorem tensorHom_comp {X Y Z W W' : C} (c : W ⟶ W') (a : X ⟶ Y) (b : Y ⟶ Z) :
    c ⊗ₘ (a ≫ b) = (𝟙 W ⊗ₘ a) ≫ (c ⊗ₘ b) := by
  rw [tensorHom_comp_tensorHom, Category.id_comp]

/-- **The Karoubi envelope of a monoidal category is monoidal.** Every axiom is checked on the
underlying morphisms of `C` (`Karoubi.hom_ext`). The naturality axioms follow from the naturality
in `C` and `f = e ≫ f ≫ e'`. For the pentagon and the triangle, naturality moves each idempotent
past the associators and unitors of `C` to the right end, where repeated idempotents are absorbed
(`Karoubi.idem`); what remains is the pentagon, resp. triangle, of `C`. -/
instance monoidal : MonoidalCategory (Karoubi C) where
  tensorObj := tensObj
  whiskerLeft P _ _ g := tensHom (𝟙 P) g
  whiskerRight f Q := tensHom f (𝟙 Q)
  tensorHom := tensHom
  tensorUnit := tensUnit
  associator P Q R := ⟨assocHom P Q R, assocInv P Q R, by ext; simp, by ext; simp⟩
  leftUnitor P := ⟨lHom P, lInv P, by ext; simp, by ext; simp⟩
  rightUnitor P := ⟨rHom P, rInv P, by ext; simp, by ext; simp⟩
  tensorHom_def f g := by ext; simp
  id_tensorHom_id P Q := by ext; simp
  tensorHom_comp_tensorHom f g h k := by ext; simp
  whiskerLeft_id P Q := by ext; simp
  id_whiskerRight P Q := by ext; simp
  associator_naturality f g h := by ext; simp
  leftUnitor_naturality f := by ext; simp
  rightUnitor_naturality f := by ext; simp
  pentagon P Q R S := by
    ext
    simp only [Karoubi.comp_f, tensHom_f, assocHom_f, tensObj_X, tensObj_p, Karoubi.id_f]
    rw [comp_tensorHom]
    simp only [Category.assoc, associator_naturality_assoc, tensorHom_comp_tensorHom,
      Karoubi.idem, Category.id_comp]
    rw [comp_tensorHom, Category.assoc, associator_naturality_assoc, tensorHom_comp_tensorHom,
      P.idem, associator_naturality_assoc]
    simp only [tensorHom_comp_tensorHom, Karoubi.idem]
    rw [tensorHom_comp P.p, id_tensorHom, tensorHom_id, pentagon_assoc]
    all_goals rfl
  triangle P Q := by
    ext
    simp only [Karoubi.comp_f, tensHom_f, assocHom_f, tensObj_X, Karoubi.id_f, lHom_f,
      rHom_f, tensUnit_p, tensUnit_X]
    simp only [Category.assoc, tensorHom_comp_tensorHom, Karoubi.idem]
    rw [id_tensorHom, leftUnitor_naturality_assoc, Q.idem, tensorHom_comp P.p, id_tensorHom,
      triangle_assoc, comp_tensorHom, tensorHom_id]

/-! The monoidal structure, read on underlying objects and morphisms. All are `rfl`. -/

@[simp] theorem tensor_X (P Q : Karoubi C) : (P ⊗ Q).X = P.X ⊗ Q.X := rfl
@[simp] theorem tensor_p (P Q : Karoubi C) : (P ⊗ Q).p = P.p ⊗ₘ Q.p := rfl
@[simp] theorem unit_X : (𝟙_ (Karoubi C)).X = 𝟙_ C := rfl
@[simp] theorem unit_p : (𝟙_ (Karoubi C)).p = 𝟙 (𝟙_ C) := rfl
@[simp] theorem whiskerLeft_f (P : Karoubi C) {Q Q' : Karoubi C} (g : Q ⟶ Q') :
    (P ◁ g).f = P.p ⊗ₘ g.f := rfl
@[simp] theorem whiskerRight_f {P P' : Karoubi C} (f : P ⟶ P') (Q : Karoubi C) :
    (f ▷ Q).f = f.f ⊗ₘ Q.p := rfl
@[simp] theorem tensorHom_f {P P' Q Q' : Karoubi C} (f : P ⟶ P') (g : Q ⟶ Q') :
    (f ⊗ₘ g).f = f.f ⊗ₘ g.f := rfl
@[simp] theorem associator_hom_f (P Q R : Karoubi C) :
    (α_ P Q R).hom.f = (α_ P.X Q.X R.X).hom ≫ (P.p ⊗ₘ (Q.p ⊗ₘ R.p)) := rfl
@[simp] theorem associator_inv_f (P Q R : Karoubi C) :
    (α_ P Q R).inv.f = (α_ P.X Q.X R.X).inv ≫ ((P.p ⊗ₘ Q.p) ⊗ₘ R.p) := rfl
@[simp] theorem leftUnitor_hom_f (P : Karoubi C) : (λ_ P).hom.f = (λ_ P.X).hom ≫ P.p := rfl
@[simp] theorem leftUnitor_inv_f (P : Karoubi C) : (λ_ P).inv.f = P.p ≫ (λ_ P.X).inv := rfl
@[simp] theorem rightUnitor_hom_f (P : Karoubi C) : (ρ_ P).hom.f = (ρ_ P.X).hom ≫ P.p := rfl
@[simp] theorem rightUnitor_inv_f (P : Karoubi C) : (ρ_ P).inv.f = P.p ≫ (ρ_ P.X).inv := rfl

section Braided
variable [BraidedCategory C]

/-- The braiding of two summands: the braiding of `C` followed by the target idempotent
`f ⊗ e`. It is a morphism of summands because the braiding of `C` is natural:
`(e ⊗ f) ≫ β = β ≫ (f ⊗ e)`. -/
@[simps]
def brHom (P Q : Karoubi C) : tensObj P Q ⟶ tensObj Q P :=
  ⟨(β_ P.X Q.X).hom ≫ (Q.p ⊗ₘ P.p), by
    simp only [tensObj_X, tensObj_p, Category.assoc]
    rw [BraidedCategory.braiding_naturality_assoc]
    simp [tensorHom_comp_tensorHom]⟩

/-- The inverse braiding of two summands, from the inverse braiding of `C`. -/
@[simps]
def brInv (P Q : Karoubi C) : tensObj Q P ⟶ tensObj P Q :=
  ⟨(β_ P.X Q.X).inv ≫ (P.p ⊗ₘ Q.p), by
    simp only [tensObj_X, tensObj_p, Category.assoc]
    rw [BraidedCategory.braiding_inv_naturality_assoc]
    simp [tensorHom_comp_tensorHom]⟩

/-- **The Karoubi envelope of a braided monoidal category is braided.** Naturality is that of
`C`. For each hexagon, the idempotents are pushed to the right end past associators and
braidings (naturality) and absorbed; what remains is the same hexagon in `C`. Nothing here uses
`β ≫ β = 𝟙`; the braiding of `Karoubi C` is not symmetric when that of `C` is not. -/
instance braided : BraidedCategory (Karoubi C) where
  braiding P Q := ⟨brHom P Q, brInv P Q, by ext; simp, by ext; simp⟩
  braiding_naturality_right P Q R f := by ext; simp
  braiding_naturality_left f R := by ext; simp
  hexagon_forward P Q R := by
    ext
    simp only [Karoubi.comp_f, brHom_f, tensor_X, tensor_p, whiskerLeft_f, whiskerRight_f,
      associator_hom_f, Category.assoc]
    simp only [BraidedCategory.braiding_naturality_assoc, associator_naturality_assoc,
      tensorHom_comp_tensorHom, Karoubi.idem]
    rw [comp_tensorHom, Category.assoc, associator_naturality_assoc, tensorHom_comp_tensorHom,
      Q.idem, BraidedCategory.braiding_naturality_assoc]
    simp only [tensorHom_comp_tensorHom, Karoubi.idem]
    rw [tensorHom_comp Q.p, id_tensorHom, tensorHom_id, BraidedCategory.hexagon_forward_assoc]
  hexagon_reverse P Q R := by
    ext
    simp only [Karoubi.comp_f, brHom_f, tensor_X, tensor_p, whiskerLeft_f, whiskerRight_f,
      associator_inv_f, Category.assoc]
    simp only [BraidedCategory.braiding_naturality_assoc, associator_inv_naturality_assoc,
      tensorHom_comp_tensorHom, Karoubi.idem]
    rw [tensorHom_comp P.p, Category.assoc, associator_inv_naturality_assoc,
      tensorHom_comp_tensorHom, Q.idem, BraidedCategory.braiding_naturality_assoc]
    simp only [tensorHom_comp_tensorHom, Karoubi.idem]
    rw [comp_tensorHom, id_tensorHom, tensorHom_id, BraidedCategory.hexagon_reverse_assoc]
@[simp] theorem braiding_hom_f (P Q : Karoubi C) :
    (β_ P Q).hom.f = (β_ P.X Q.X).hom ≫ (Q.p ⊗ₘ P.p) := rfl
@[simp] theorem braiding_inv_f (P Q : Karoubi C) :
    (β_ P Q).inv.f = (β_ P.X Q.X).inv ≫ (P.p ⊗ₘ Q.p) := rfl

end Braided

/-! ## The inclusion `C ⥤ Karoubi C`

On objects `X ↦ (X, 𝟙)`; the tensor product of two such summands is again of this form, and
the structure morphisms of `Karoubi C` between them are those of `C` (the idempotents are
identities). So the inclusion is a strict monoidal functor carrying the braiding of `C` to that
of `Karoubi C`. -/

theorem toKaroubi_tensorObj (X Y : C) :
    (toKaroubi C).obj X ⊗ (toKaroubi C).obj Y = (toKaroubi C).obj (X ⊗ Y) := by
  fapply Karoubi.ext
  · rfl
  · simp
    exact MonoidalCategory.id_tensorHom_id _ _

theorem toKaroubi_tensorHom {X X' Y Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') :
    ((toKaroubi C).map f ⊗ₘ (toKaroubi C).map g).f = f ⊗ₘ g := rfl

theorem toKaroubi_associator (X Y Z : C) :
    (α_ ((toKaroubi C).obj X) ((toKaroubi C).obj Y) ((toKaroubi C).obj Z)).hom.f =
      (α_ X Y Z).hom := by
  simp
  erw [MonoidalCategory.id_tensorHom_id, MonoidalCategory.id_tensorHom_id, Category.comp_id]
  rfl

theorem toKaroubi_braiding [BraidedCategory C] (X Y : C) :
    (β_ ((toKaroubi C).obj X) ((toKaroubi C).obj Y)).hom.f = (β_ X Y).hom := by
  simp
  erw [MonoidalCategory.id_tensorHom_id, Category.comp_id]
  rfl

end Generic

/-! ## The Temperley–Lieb case -/

section TL

open QOU.HeckeTemperleyLieb.TLRect

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-- `Karoubi (TLCat K δ)` is monoidal: the summands `(n, e)` of strand objects tensor by
juxtaposition, `(n, e) ⊗ (m, f) = (n + m, e ⊗ f)`. -/
noncomputable example : MonoidalCategory (Karoubi (TLCat K δ)) := inferInstance

theorem tl_tensor_X (P Q : Karoubi (TLCat K δ)) : (P ⊗ Q).X.n = P.X.n + Q.X.n := rfl

/-- **The Kauffman braiding on the Karoubi envelope of the Temperley–Lieb category.** For a unit
`A` with `δ = −(A² + A⁻²)`, the braiding of `(n, e)` and `(m, f)` is the crossing of `n` strands
over `m` strands (`brIso`) followed by `f ⊗ e`. -/
noncomputable def karoubiKaufBraided (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2)) :
    BraidedCategory (Karoubi (TLCat K δ)) :=
  @braided _ _ _ (kaufBraided A hδ)

/-- On a summand `(n, e)` and `(m, f)` the braiding is the Kauffman crossing followed by the
idempotents. -/
theorem karoubiKaufBraided_hom_f (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))
    (P Q : Karoubi (TLCat K δ)) :
    (((karoubiKaufBraided A hδ).braiding P Q).hom).f =
      ((kaufBraided A hδ).braiding P.X Q.X).hom ≫ (Q.p ⊗ₘ P.p) := rfl

/-- On the image of one strand the braiding is the Kauffman crossing `σ = A·1 + A⁻¹·U`. -/
theorem karoubiKaufBraided_one_one (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2)) :
    (((karoubiKaufBraided A hδ).braiding ((toKaroubi _).obj (obj δ 1))
      ((toKaroubi _).obj (obj δ 1))).hom).f = kauf δ A := by
  rw [karoubiKaufBraided_hom_f]
  simp only [toKaroubi_obj_X, toKaroubi_obj_p]
  erw [MonoidalCategory.id_tensorHom_id, Category.comp_id]
  exact kaufBraided_one_one A hδ

end TL

/-! ## Non-vacuity over `ℚ` at `A = 2` -/

open QOU.HeckeTemperleyLieb.TLRect in
/-- **The braiding of `Karoubi (TLCat ℚ δ)` is not symmetric** at `A = 2`, `δ = −(4 + 1/4)`:
on the summand of one strand, `β ≫ β ≠ 𝟙`. The underlying morphism is `σ ≫ σ` in `TLCat`, which
is not the identity (`kauf_sq_ne_id_rat`). -/
theorem karoubi_braiding_sq_ne_id :
    letI := karoubiKaufBraided A2 rfl
    (β_ ((toKaroubi _).obj (obj δ2 1)) ((toKaroubi _).obj (obj δ2 1))).hom ≫
      (β_ ((toKaroubi _).obj (obj δ2 1)) ((toKaroubi _).obj (obj δ2 1))).hom ≠ 𝟙 _ := by
  letI := karoubiKaufBraided A2 rfl
  intro h
  have h' := congrArg Karoubi.Hom.f h
  rw [Karoubi.comp_f, karoubiKaufBraided_one_one, Karoubi.id_f] at h'
  change kauf δ2 A2 ≫ kauf δ2 A2 = 𝟙 (obj δ2 1) ⊗ₘ 𝟙 (obj δ2 1) at h'
  rw [MonoidalCategory.id_tensorHom_id] at h'
  exact kauf_sq_ne_id_rat h'
