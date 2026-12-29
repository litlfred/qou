import Mathlib.CategoryTheory.Quotient
import Mathlib.CategoryTheory.Limits.Shapes.IsTerminal
import MathlibExt.FundamentalComoduleMaps

/-!
# Pairs of a base and a bialgebra: lifts and terminal objects up to conjugation

`R` is a commutative ring and `𝓑` a category. A `Family` is a family of bialgebras over `R`, each with a
comodule whose coefficients generate it, together with the isomorphisms between these comodules that are
allowed; the allowed isomorphisms contain the identities and are closed under composition. For instance
each comodule can carry a volume form or a bilinear form, and the allowed isomorphisms preserve it.

An object of `Pair 𝓑 F` is an object of `𝓑` with a member of the family. A morphism `X ⟶ Y` is a morphism
of the bases with an algebra map from the bialgebra of `Y` to that of `X` that covers an allowed
isomorphism of the comodules. Two morphisms are gauge equivalent when they have the same map of the bases
and their algebra maps differ by conjugation by a point.

* `exists_lift_iff`, `lift_unique_iff`: lifts of a map of the bases, and when they are gauge equivalent.
* `nonempty_isTerminal_gauge_iff`: an object is terminal in the category of gauge classes if and only if
  its base is terminal and every member of the family has a map to it, unique up to conjugation.
* `nonempty_isTerminal_iff`: the same without gauge classes.
* `gaugeRigid_iff`: for one bialgebra, the condition says that every allowed automorphism of `V` that is
  covered by an algebra map is a point followed by an automorphism of the comodule.
-/

set_option autoImplicit false

open CategoryTheory

universe u v w u₁ v₁ i

namespace MathlibExt.FundamentalComoduleMaps

open GeneratedBialgebra

/-- A family of bialgebras with generating comodules, and the allowed isomorphisms of the comodules. -/
structure Family (R : Type u) [CommRing R] where
  /-- The index type. -/
  ι : Type i
  /-- The bialgebras. -/
  H : ι → GeneratedBialgebra.{u, v, w} R
  /-- The allowed isomorphisms. -/
  Allowed : ∀ {a b : ι}, ((H a).V ≃ₗ[R] (H b).V) → Prop
  refl : ∀ a, Allowed (LinearEquiv.refl R (H a).V)
  trans : ∀ {a b c : ι} {g : (H a).V ≃ₗ[R] (H b).V} {h : (H b).V ≃ₗ[R] (H c).V},
    Allowed g → Allowed h → Allowed (g.trans h)

variable {R : Type u} [CommRing R]

/-- The algebra maps from the member `a` to the member `b` that cover an allowed isomorphism. -/
def Family.IsMap (F : Family.{u, v, w, i} R) {a b : F.ι} (φ : (F.H a).A →ₐ[R] (F.H b).A) : Prop :=
  ∃ g : (F.H a).V ≃ₗ[R] (F.H b).V, F.Allowed g ∧ Covers φ g

/-- Any two maps from `a` to `b` differ by conjugation by a point of `a`. -/
def Family.GaugeRigid (F : Family.{u, v, w, i} R) (a b : F.ι) : Prop :=
  ∀ φ φ' : (F.H a).A →ₐ[R] (F.H b).A, F.IsMap φ → F.IsMap φ' →
    ∃ P : (F.H a).Point, φ' = φ.comp P.conj

/-- An object of `𝓑` with a member of the family. -/
structure Pair (𝓑 : Type u₁) (F : Family.{u, v, w, i} R) where
  /-- The base. -/
  base : 𝓑
  /-- The member of the family. -/
  idx : F.ι

variable {𝓑 : Type u₁} [Category.{v₁} 𝓑] {F : Family.{u, v, w, i} R}

/-- A morphism of the bases with an algebra map in the other direction. -/
@[ext] structure Pair.Hom (X Y : Pair 𝓑 F) where
  /-- The map of the bases. -/
  onBase : X.base ⟶ Y.base
  /-- The algebra map. -/
  onAlg : (F.H Y.idx).A →ₐ[R] (F.H X.idx).A
  /-- It covers an allowed isomorphism. -/
  isMap : F.IsMap onAlg

theorem Family.IsMap.id (F : Family.{u, v, w, i} R) (a : F.ι) : F.IsMap (AlgHom.id R (F.H a).A) :=
  ⟨_, F.refl a, Covers.refl _⟩

theorem Family.IsMap.comp {a b c : F.ι} {φ : (F.H a).A →ₐ[R] (F.H b).A}
    {ψ : (F.H b).A →ₐ[R] (F.H c).A} (hψ : F.IsMap ψ) (hφ : F.IsMap φ) : F.IsMap (ψ.comp φ) := by
  obtain ⟨g, hg, hφ⟩ := hφ
  obtain ⟨h, hh, hψ⟩ := hψ
  exact ⟨_, F.trans hg hh, hφ.trans hψ⟩

instance : Category (Pair 𝓑 F) where
  Hom := Pair.Hom
  id X := ⟨𝟙 X.base, AlgHom.id R _, .id F _⟩
  comp f g := ⟨f.onBase ≫ g.onBase, f.onAlg.comp g.onAlg, f.isMap.comp g.isMap⟩
  id_comp _ := Pair.Hom.ext (Category.id_comp _) rfl
  comp_id _ := Pair.Hom.ext (Category.comp_id _) rfl
  assoc _ _ _ := Pair.Hom.ext (Category.assoc _ _ _) rfl

/-- Two morphisms are gauge equivalent when they have the same map of the bases and their algebra maps
differ by conjugation by a point. -/
def gaugeRel : HomRel (Pair 𝓑 F) := fun _ Y f f' =>
  Pair.Hom.onBase f = Pair.Hom.onBase f' ∧
    ∃ P : (F.H Y.idx).Point, Pair.Hom.onAlg f' = (Pair.Hom.onAlg f).comp P.conj

instance : Congruence (gaugeRel (𝓑 := 𝓑) (F := F)) where
  equivalence := {
    refl := fun f => ⟨rfl, Point.one _, by rw [Point.conj_one]; rfl⟩
    symm := by
      rintro f f' ⟨h, P, hP⟩
      refine ⟨h.symm, P.symm, ?_⟩
      rw [hP, AlgHom.comp_assoc, Point.conj_symm]; rfl
    trans := by
      rintro f f' f'' ⟨h, P, hP⟩ ⟨h', Q, hQ⟩
      refine ⟨h.trans h', P.prod Q, ?_⟩
      rw [hQ, hP, AlgHom.comp_assoc, Point.conj_prod] }
  comp_left := by
    rintro X Y Z f g g' ⟨h, P, hP⟩
    refine ⟨congrArg (Pair.Hom.onBase f ≫ ·) h, P, ?_⟩
    change (Pair.Hom.onAlg f).comp (Pair.Hom.onAlg g') = _
    rw [hP]; rfl
  comp_right := by
    rintro X Y Z f f' g ⟨h, P, hP⟩
    obtain ⟨e, -, he⟩ := Pair.Hom.isMap g
    refine ⟨congrArg (· ≫ Pair.Hom.onBase g) h, P.comap he, ?_⟩
    change (Pair.Hom.onAlg f').comp (Pair.Hom.onAlg g) = _
    rw [hP, AlgHom.comp_assoc, P.conj_comp he]; rfl

/-- A map of the bases lifts if and only if the bialgebras have a map that covers an allowed
isomorphism. -/
theorem exists_lift_iff (X Y : Pair 𝓑 F) (m : X.base ⟶ Y.base) :
    (∃ f : X ⟶ Y, Pair.Hom.onBase f = m) ↔
      ∃ φ : (F.H Y.idx).A →ₐ[R] (F.H X.idx).A, F.IsMap φ :=
  ⟨fun ⟨f, _⟩ => ⟨Pair.Hom.onAlg f, Pair.Hom.isMap f⟩, fun ⟨φ, h⟩ => ⟨⟨m, φ, h⟩, rfl⟩⟩

/-- Any two lifts of a map of the bases are gauge equivalent if and only if any two maps of the bialgebras
differ by a conjugation. -/
theorem lift_unique_iff (X Y : Pair 𝓑 F) (m : X.base ⟶ Y.base) :
    (∀ f f' : X ⟶ Y, Pair.Hom.onBase f = m → Pair.Hom.onBase f' = m → gaugeRel f f') ↔
      F.GaugeRigid Y.idx X.idx := by
  constructor
  · intro h φ φ' hφ hφ'
    exact (h ⟨m, φ, hφ⟩ ⟨m, φ', hφ'⟩ rfl rfl).2
  · intro h f f' hf hf'
    exact ⟨hf.trans hf'.symm, h _ _ (Pair.Hom.isMap f) (Pair.Hom.isMap f')⟩

/-- Terminal objects in terms of unique morphisms. -/
theorem nonempty_isTerminal_iff_unique {𝒞 : Type*} [Category 𝒞] (Y : 𝒞) :
    Nonempty (Limits.IsTerminal Y) ↔ ∀ X : 𝒞, Nonempty (X ⟶ Y) ∧ ∀ f f' : X ⟶ Y, f = f' :=
  ⟨fun ⟨h⟩ X => ⟨⟨h.from X⟩, h.hom_ext⟩, fun h =>
    ⟨Limits.IsTerminal.ofUniqueHom (fun X => (h X).1.some) fun X _ => (h X).2 _ _⟩⟩

/-- **Terminal up to gauge.** An object is terminal in the category of gauge classes if and only if its
base is terminal, and each member of the family receives a map from the bialgebra of the object, unique up
to conjugation by a point. -/
theorem nonempty_isTerminal_gauge_iff (Y : Pair 𝓑 F) :
    Nonempty (Limits.IsTerminal ((Quotient.functor (gaugeRel (𝓑 := 𝓑) (F := F))).obj Y)) ↔
      Nonempty (Limits.IsTerminal Y.base) ∧ ∀ a : F.ι,
        (∃ φ : (F.H Y.idx).A →ₐ[R] (F.H a).A, F.IsMap φ) ∧ F.GaugeRigid Y.idx a := by
  rw [nonempty_isTerminal_iff_unique, nonempty_isTerminal_iff_unique]
  constructor
  · intro h
    have h1 : ∀ X : Pair 𝓑 F, Nonempty (X ⟶ Y) ∧ ∀ f f' : X ⟶ Y, gaugeRel f f' := fun X => by
      obtain ⟨⟨f⟩, hu⟩ := h ((Quotient.functor gaugeRel).obj X)
      obtain ⟨f, -⟩ := (Quotient.functor (gaugeRel (𝓑 := 𝓑) (F := F))).map_surjective f
      exact ⟨⟨f⟩, fun f f' => (Quotient.functor_map_eq_iff gaugeRel f f').mp (hu _ _)⟩
    refine ⟨fun b => ?_, fun a => ?_⟩
    · obtain ⟨⟨f⟩, hu⟩ := h1 ⟨b, Y.idx⟩
      exact ⟨⟨Pair.Hom.onBase f⟩, fun m m' =>
        (hu ⟨m, AlgHom.id R _, .id F _⟩ ⟨m', AlgHom.id R _, .id F _⟩).1⟩
    · obtain ⟨⟨f⟩, hu⟩ := h1 ⟨Y.base, a⟩
      exact ⟨⟨Pair.Hom.onAlg f, Pair.Hom.isMap f⟩,
        (lift_unique_iff ⟨Y.base, a⟩ Y (𝟙 _)).mp fun f f' _ _ => hu f f'⟩
  · rintro ⟨hb, hF⟩ X
    obtain ⟨⟨m⟩, hm⟩ := hb X.as.base
    obtain ⟨⟨φ, hφ⟩, hu⟩ := hF X.as.idx
    refine ⟨⟨(Quotient.functor gaugeRel).map (⟨m, φ, hφ⟩ : X.as ⟶ Y)⟩, fun f f' => ?_⟩
    obtain ⟨f, rfl⟩ := (Quotient.functor (gaugeRel (𝓑 := 𝓑) (F := F))).map_surjective f
    obtain ⟨f', rfl⟩ := (Quotient.functor (gaugeRel (𝓑 := 𝓑) (F := F))).map_surjective f'
    exact CategoryTheory.Quotient.sound _ ⟨hm _ _, hu _ _ (Pair.Hom.isMap f) (Pair.Hom.isMap f')⟩

/-- **Terminal without gauge classes.** An object is terminal if and only if its base is terminal and each
member of the family receives exactly one map from the bialgebra of the object. -/
theorem nonempty_isTerminal_iff (Y : Pair 𝓑 F) :
    Nonempty (Limits.IsTerminal Y) ↔ Nonempty (Limits.IsTerminal Y.base) ∧
      ∀ a : F.ι, ∃! φ : (F.H Y.idx).A →ₐ[R] (F.H a).A, F.IsMap φ := by
  rw [nonempty_isTerminal_iff_unique, nonempty_isTerminal_iff_unique]
  constructor
  · intro h
    refine ⟨fun b => ?_, fun a => ?_⟩
    · obtain ⟨⟨f⟩, hu⟩ := h ⟨b, Y.idx⟩
      exact ⟨⟨Pair.Hom.onBase f⟩, fun m m' => congrArg Pair.Hom.onBase
        (hu ⟨m, AlgHom.id R _, .id F _⟩ ⟨m', AlgHom.id R _, .id F _⟩)⟩
    · obtain ⟨⟨f⟩, hu⟩ := h ⟨Y.base, a⟩
      exact ⟨Pair.Hom.onAlg f, Pair.Hom.isMap f, fun φ hφ =>
        congrArg Pair.Hom.onAlg (hu ⟨𝟙 _, φ, hφ⟩ ⟨𝟙 _, _, Pair.Hom.isMap f⟩)⟩
  · rintro ⟨hb, hF⟩ X
    obtain ⟨⟨m⟩, hm⟩ := hb X.base
    obtain ⟨φ, hφ, hu⟩ := hF X.idx
    exact ⟨⟨⟨m, φ, hφ⟩⟩, fun f f' => Pair.Hom.ext (hm _ _)
      ((hu _ (Pair.Hom.isMap f)).trans (hu _ (Pair.Hom.isMap f')).symm)⟩

/-- **The condition on one bialgebra.** Any two maps of `a` to itself differ by a conjugation if and only if
every allowed automorphism of `V` that is covered by an algebra map is a point followed by an automorphism
of the comodule. -/
theorem gaugeRigid_iff (a : F.ι) : F.GaugeRigid a a ↔
    ∀ g : (F.H a).V ≃ₗ[R] (F.H a).V, F.Allowed g → (∃ φ, Covers φ g) →
      ∃ (P : (F.H a).Point) (c : (F.H a).V ≃ₗ[R] (F.H a).V),
        Covers (AlgHom.id R (F.H a).A) c ∧ g = P.act.trans c := by
  constructor
  · rintro h g hg ⟨φ, hφ⟩
    obtain ⟨P, hP⟩ := h _ φ (.id F a) ⟨g, hg, hφ⟩
    exact ⟨P, (covers_conj_iff (Covers.refl _) hφ P).mp hP⟩
  · intro h
    have key : ∀ φ : (F.H a).A →ₐ[R] (F.H a).A, F.IsMap φ → ∃ P : (F.H a).Point, φ = P.conj := by
      rintro φ ⟨g, hg, hφ⟩
      obtain ⟨P, hP⟩ := h g hg ⟨φ, hφ⟩
      exact ⟨P, (covers_conj_iff (Covers.refl _) hφ P).mpr hP⟩
    intro φ φ' hφ hφ'
    obtain ⟨P, rfl⟩ := key φ hφ
    obtain ⟨Q, rfl⟩ := key φ' hφ'
    refine ⟨P.symm.prod Q, ?_⟩
    rw [← Point.conj_prod, ← AlgHom.comp_assoc, Point.conj_symm, AlgHom.id_comp]

/-- **One bialgebra.** If every object carries the same bialgebra, an object is terminal up to gauge if and
only if its base is terminal and the condition of `gaugeRigid_iff` holds. -/
theorem nonempty_isTerminal_gauge_iff_of_unique [Unique F.ι] (Y : Pair 𝓑 F) :
    Nonempty (Limits.IsTerminal ((Quotient.functor (gaugeRel (𝓑 := 𝓑) (F := F))).obj Y)) ↔
      Nonempty (Limits.IsTerminal Y.base) ∧ F.GaugeRigid Y.idx Y.idx := by
  rw [nonempty_isTerminal_gauge_iff]
  refine and_congr_right fun _ => ⟨fun h => (h _).2, fun h a => ?_⟩
  obtain rfl : Y.idx = a := Subsingleton.elim _ _
  exact ⟨⟨_, .id F _⟩, h⟩

end MathlibExt.FundamentalComoduleMaps
