import MathlibExt.FibredGerbe.Obstruction

/-!
# Gerbes banded by an abelian sheaf, and Giraud's neutrality criterion

`C` is a category with a Grothendieck topology `J`, and `𝒩` is a sheaf of commutative groups on it.

* `point C`: the gerbe with one object and one morphism over everything.
* `Banding J 𝒢 𝒩`: an `𝒩`-banding of a gerbe `𝒢`. For every object `x` over `T`, `chi x` is an
  isomorphism of groups from `𝒩(T)` onto the automorphisms of `x`, and it commutes with all
  morphisms of `𝒢`.
* `Banding.toCentralExtension`, `Banding.ofCentralExtension`: an `𝒩`-banded gerbe is the same thing
  as a central extension `1 → 𝒩 → 𝒢 → point → 1`. The band is the kernel, and the kernel is
  everything because the base has no automorphisms.
* `Banding.neutral_iff`: **Giraud's criterion.** On a site with a final object `X`, an `𝒩`-banded
  gerbe has an object over `X` (it is *neutral*) if and only if its class in the colimit of Čech
  `H²(X, 𝒩)` over all covers is trivial. This is Yekutieli's Theorem 4.17 for the extension
  `𝒢 → point`. As there, the class is assumed to be defined, that is, to come from some local
  lift with a gluing.

-- Ref: [yekutieli2010] §3 (Definition 3.21) and §4 (Theorem 4.17), arXiv:0801.0083.
-- Ref: J. Giraud, *Cohomologie non abélienne*, Springer 1971, Chap. IV §3.4 (neutral gerbes).
-/

set_option autoImplicit false

universe w' w₁ w₂ w₃ w₄ w v u

namespace MathlibExt.FibredGerbe

open CategoryTheory Opposite Limits _root_.CentralExtension.CechGerbe

variable {C : Type u} [Category.{v} C]

variable (C) in
/-- The gerbe with one object and one morphism over every arrow. -/
def point : FibredGroupoid.{w₃, w₄} C where
  Obj _ := PUnit
  Hom _ _ _ := PUnit
  id _ := PUnit.unit
  comp := @fun _ _ _ _ _ _ _ _ _ _ _ _ => PUnit.unit
  id_comp := by intros; rfl
  comp_id := by intros; rfl
  assoc := by intros; rfl
  pull _ _ := ⟨PUnit.unit, ⟨PUnit.unit⟩⟩
  lift := by intros; exact ⟨PUnit.unit, rfl, fun _ _ => rfl⟩

/-- `point C` is a gerbe for every topology. -/
theorem point_isGerbe (J : GrothendieckTopology C) :
    FibredGroupoid.IsGerbe.{w'} (point.{w₃, w₄} C) J where
  isStack := by
    refine ⟨fun _ _ _ _ _ _ _ => ⟨PUnit.unit, fun _ _ _ _ => rfl, fun _ _ => rfl⟩, ?_⟩
    intros
    exact ⟨PUnit.unit, fun _ => PUnit.unit, fun _ _ _ _ _ _ _ _ => rfl⟩
  locallyNonempty T := ⟨⊤, J.top_mem T, fun _ _ _ => ⟨PUnit.unit⟩⟩
  locallyConnected {T} _ _ :=
    ⟨⊤, J.top_mem T, fun _ _ _ => ⟨PUnit.unit, ⟨PUnit.unit⟩, ⟨PUnit.unit⟩⟩⟩

/-- **A gerbe banded by an abelian sheaf `𝒩`.** Every `chi x` is an isomorphism of groups from
`𝒩(T)` onto the automorphisms of `x` over `𝟙 T`, and it commutes with all morphisms of `𝒢`. -/
structure Banding (J : GrothendieckTopology C) (𝒢 : FibredGroupoid.{w₁, w₂} C)
    (𝒩 : Cᵒᵖ ⥤ GrpCat.{w}) where
  isGerbe : FibredGroupoid.IsGerbe.{w'} 𝒢 J
  isSheaf : Presheaf.IsSheaf J (𝒩 ⋙ forget GrpCat)
  mul_comm : ∀ (T : Cᵒᵖ) (m n : 𝒩.obj T), m * n = n * m
  chi : ∀ {T : C} (x : 𝒢.Obj T), 𝒩.obj (op T) → 𝒢.Hom (𝟙 T) x x
  chi_mul : ∀ {T : C} (x : 𝒢.Obj T) (m n : 𝒩.obj (op T)),
    chi x (m * n) = 𝒢.comp (Category.comp_id _) (chi x m) (chi x n)
  chi_injective : ∀ {T : C} (x : 𝒢.Obj T), Function.Injective (chi x)
  chi_surjective : ∀ {T : C} (x : 𝒢.Obj T), Function.Surjective (chi x)
  chi_comm : ∀ {S T : C} {f : S ⟶ T} {x : 𝒢.Obj S} {y : 𝒢.Obj T} (a : 𝒢.Hom f x y)
    (n : 𝒩.obj (op T)),
    𝒢.comp (Category.id_comp f) (chi x (𝒩.map f.op n)) a
      = 𝒢.comp (Category.comp_id f) a (chi y n)

namespace Banding

variable {J : GrothendieckTopology C} {𝒢 : FibredGroupoid.{w₁, w₂} C} {𝒩 : Cᵒᵖ ⥤ GrpCat.{w}}

/-- The map from a gerbe to `point C`. -/
def toPoint (𝒢 : FibredGroupoid.{w₁, w₂} C) : FibredMap 𝒢 (point.{w₃, w₄} C) where
  obj _ := PUnit.unit
  map _ := PUnit.unit
  map_id _ := rfl
  map_comp := by intros; rfl

/-- **A banded gerbe is a central extension of `point C`** by its band. -/
def toCentralExtension (B : Banding.{w'} J 𝒢 𝒩) :
    CentralExtension.{w'} J 𝒢 (point.{w₃, w₄} C) 𝒩 where
  F := toPoint 𝒢
  isGerbe := B.isGerbe
  isGerbe' := point_isGerbe J
  weakEpi :=
    { obj_surj := fun {T} _ => by
        obtain ⟨R, hR, h⟩ := B.isGerbe.locallyNonempty T
        refine ⟨R, hR, fun V g hg => ?_⟩
        obtain ⟨x⟩ := h g hg
        exact ⟨x, ⟨PUnit.unit⟩⟩
      iso_surj := fun x y _ => by
        obtain ⟨R, hR, h⟩ := B.isGerbe.locallyConnected x y
        refine ⟨R, hR, fun V g hg => ?_⟩
        obtain ⟨z, ⟨a⟩, ⟨b⟩⟩ := h g hg
        exact ⟨z, a, b, rfl⟩ }
  isSheaf := B.isSheaf
  mul_comm := B.mul_comm
  chi := B.chi
  chi_mul := B.chi_mul
  chi_injective := B.chi_injective
  chi_comm := B.chi_comm
  exact x m := ⟨fun _ => B.chi_surjective x m, fun _ => rfl⟩

/-- **Conversely, a central extension of `point C` is a banding** of its total gerbe: the kernel of
the map to `point C` is every automorphism. -/
def ofCentralExtension (E : CentralExtension.{w'} J 𝒢 (point.{w₃, w₄} C) 𝒩) :
    Banding.{w'} J 𝒢 𝒩 where
  isGerbe := E.isGerbe
  isSheaf := E.isSheaf
  mul_comm := E.mul_comm
  chi := E.chi
  chi_mul := E.chi_mul
  chi_injective := E.chi_injective
  chi_surjective x m := (E.exact x m).1 rfl
  chi_comm := E.chi_comm

@[simp]
theorem ofCentralExtension_toCentralExtension (B : Banding.{w'} J 𝒢 𝒩) :
    ofCentralExtension (toCentralExtension B : CentralExtension.{w'} J 𝒢 (point.{w₃, w₄} C) 𝒩)
      = B := rfl

/-- **Giraud's neutrality criterion.** Let `𝒢` be a gerbe banded by the abelian sheaf `𝒩`, on a site
with a final object `X`, and let `x` be its class in the colimit of Čech `H²(X, 𝒩)` over all covers
(the class of the extension `𝒢 → point`, assumed defined). Then `𝒢` has an object over `X` if and
only if `x` is trivial. -/
theorem neutral_iff (B : Banding.{max u v} J 𝒢 𝒩) {X : C} (hX : IsTerminal X)
    {x : CechH2 𝒩 (IsCovering J : Cover.{max u v} X → Prop)}
    (hx : (toCentralExtension B :
      CentralExtension.{max u v} J 𝒢 (point.{w₃, w₄} C) 𝒩).IsObstructionClass PUnit.unit x) :
    Nonempty (𝒢.Obj X) ↔ x = trivialClass J X 𝒩 := by
  have H := CentralExtension.yekutieli_theorem_4_17 hX hx
  exact ⟨fun ⟨i⟩ => H.1 ⟨i, ⟨PUnit.unit⟩⟩, fun h => let ⟨i, _⟩ := H.2 h; ⟨i⟩⟩

end Banding

/-! ### Existence of the obstruction class: what is automatic and what is not -/

namespace CentralExtension

variable {J : GrothendieckTopology C} {𝒢 : FibredGroupoid.{w₁, w₂} C}
  {ℋ : FibredGroupoid.{w₃, w₄} C} {𝒩 : Cᵒᵖ ⥤ GrpCat.{w}}
  (E : CentralExtension.{max u v} J 𝒢 ℋ 𝒩) {X : C} (j : ℋ.Obj X)

/-- **First step of Yekutieli's existence theorem for obstruction classes (§5).** Every object
of `ℋ` has a local lift to `𝒢` on a covering of `X`: `F` is locally essentially surjective. -/
theorem exists_localLift :
    ∃ 𝒰 : Cover.{max u v} X, IsCovering J 𝒰 ∧ Nonempty (E.LocalLift j 𝒰) := by
  obtain ⟨R, hR, h⟩ := E.weakEpi.obj_surj j
  exact ⟨sieveCover R, sieveCover_covering hR,
    ⟨⟨fun q => (h q.1.2 q.2).choose, fun q => (h q.1.2 q.2).choose_spec.some⟩⟩⟩

/-- **The class exists exactly when some local lift on a covering has a gluing.** By
`exists_localLift` a local lift always exists, so the only obstruction to the existence of the
class is lifting the isomorphisms `(hom l)⁻¹ ∘ hom k` of `ℋ` on the overlaps to natural families in
`𝒢`. Yekutieli (§5, the lemma before the existence theorem) supplies this lift when the
overlaps are `𝒩`-acyclic and there are enough `𝒩`-acyclic coverings; on a general site the class
need not exist in Čech cohomology. -/
theorem exists_isObstructionClass_iff (hX : IsTerminal X) :
    (∃ x, E.IsObstructionClass j x) ↔
      ∃ (𝒰 : Cover.{max u v} X) (_ : IsCovering J 𝒰) (L : E.LocalLift j 𝒰),
        Nonempty (Gluing L) := by
  constructor
  · rintro ⟨_, 𝒰, h𝒰, L, G, -, -, -⟩
    exact ⟨𝒰, h𝒰, L, ⟨G⟩⟩
  · rintro ⟨𝒰, h𝒰, L, ⟨G⟩⟩
    exact G.exists_isObstructionClass hX h𝒰

end CentralExtension

end MathlibExt.FibredGerbe
