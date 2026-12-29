import MathlibExt.FibredGerbe.Trivialization
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.Limits
import Mathlib.Topology.Sheaves.SheafCondition.UniqueGluing
import Mathlib.Topology.Sheaves.Forget
import Mathlib.Topology.Sheaves.Stalks
import Mathlib.Algebra.Category.Grp.Abelian
import Mathlib.CategoryTheory.Sites.Abelian
import Mathlib.CategoryTheory.Preadditive.Injective.Basic

/-!
# Cocycles with values in an injective sheaf split

`discont F` is the sheaf of the families `(s p)` of elements of the stalks of `F`, without any
condition of continuity. For every cover its 1-cocycles and 2-cocycles split, by an explicit
formula. An injective sheaf of abelian groups `I` is a direct summand of `discont I`, so its
cocycles split as well (`splitOne_of_injective`, `splitTwo_of_injective`).

-- Ref: [yekutieli2010] §6, arXiv:0801.0083.
-/

set_option autoImplicit false

universe w' u

namespace MathlibExt.FibredGerbe

open CategoryTheory Opposite TopologicalSpace TopCat

variable {X : Type u} [TopologicalSpace X]

/-- Sheaves of abelian groups on `X`. -/
abbrev AbSheaf (X : Type u) [TopologicalSpace X] :=
  CategoryTheory.Sheaf (Opens.grothendieckTopology X) AddCommGrpCat.{u}

/-- The sheaf `F` as a sheaf on an object of `TopCat`. -/
abbrev AbSheaf.top (F : AbSheaf X) : TopCat.Sheaf AddCommGrpCat.{u} (TopCat.of X) := F

theorem AbSheaf.ext_of_cover (F : AbSheaf X) {U : Opens X} {ι : Type u} {V : ι → Opens X}
    (hV : ∀ k, V k ≤ U) (hU : U ≤ ⨆ k, V k) {s t : F.obj.obj (op U)}
    (h : ∀ k, rsL F.obj (hV k) s = rsL F.obj (hV k) t) : s = t :=
  F.top.eq_of_locally_eq' V U (fun k => homOfLE (hV k)) hU s t h

theorem AbSheaf.exists_glue (F : AbSheaf X) {U : Opens X} {ι : Type u} {V : ι → Opens X}
    (hV : ∀ k, V k ≤ U) (hU : U ≤ ⨆ k, V k) (s : ∀ k, F.obj.obj (op (V k)))
    (h : ∀ k l, rsL F.obj (inf_le_left : V k ⊓ V l ≤ V k) (s k) = rsL F.obj inf_le_right (s l)) :
    ∃ t : F.obj.obj (op U), ∀ k, rsL F.obj (hV k) t = s k :=
  (F.top.existsUnique_gluing' V U (fun k => homOfLE (hV k)) hU s h).exists

/-! ### Discontinuous sections -/

section Discont

variable (M : X → AddCommGrpCat.{u})

/-- The presheaf of the families of elements of the groups `M p`. -/
def discontPresheaf : (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{u} where
  obj T := AddCommGrpCat.of (∀ p : T.unop, M p)
  map f := AddCommGrpCat.ofHom
    { toFun := fun s p => s ⟨p.1, leOfHom f.unop p.2⟩
      map_zero' := rfl
      map_add' := fun _ _ => rfl }

theorem discontPresheaf_isSheaf :
    Presheaf.IsSheaf (Opens.grothendieckTopology X) (discontPresheaf M) := by
  refine (TopCat.Presheaf.isSheaf_iff_isSheaf_comp (X := TopCat.of X) (forget AddCommGrpCat.{u})
    (discontPresheaf M)).2 (TopCat.Presheaf.isSheaf_of_isSheafUniqueGluing_types _ ?_)
  intro ι U s hs
  have key : ∀ p : (iSup U : Opens X), ∃ k, p.1 ∈ U k := fun p => Opens.mem_iSup.1 p.2
  choose i hi using key
  have agree : ∀ k l (p : X) (hk : p ∈ U k) (hl : p ∈ U l),
      (show ∀ p : U k, M p from s k) ⟨p, hk⟩ = (show ∀ p : U l, M p from s l) ⟨p, hl⟩ :=
    fun k l p hk hl => congrFun (hs k l) ⟨p, hk, hl⟩
  refine ⟨fun p => (show ∀ q : U (i p), M q from s (i p)) ⟨p.1, hi p⟩, fun k => ?_, fun t ht => ?_⟩
  · exact funext fun p => agree _ _ _ _ _
  · exact funext fun p => congrFun (ht (i p)) ⟨p.1, hi p⟩

/-- The sheaf of discontinuous sections. -/
def discont : AbSheaf X := ⟨discontPresheaf M, discontPresheaf_isSheaf M⟩

variable {ι : Type w'} {V : ι → Opens X}

theorem splitOne_discont : CentralFiltration.SplitOne (discont M).obj V := by
  intro c hc
  let c' : ∀ k l (p : X), p ∈ V k → p ∈ V l → M p := fun k l p hk hl =>
    (show ∀ q : (V k ⊓ V l : Opens X), M q from c k l) ⟨p, hk, hl⟩
  have h : ∀ k l m p hk hl hm, c' k l p hk hl + c' l m p hl hm = c' k m p hk hm :=
    fun k l m p hk hl hm => congrFun (hc k l m) ⟨p, ⟨hk, hl⟩, hm⟩
  have key : ∀ p : X, (∃ k, p ∈ V k) → ∃ k, p ∈ V k := fun _ h => h
  choose i hi using key
  refine ⟨fun k => fun p : V k => c' (i p ⟨k, p.2⟩) k p (hi _ _) p.2, fun k l => ?_⟩
  refine funext fun p : (V k ⊓ V l : Opens X) => ?_
  exact eq_sub_of_add_eq' (h (i p ⟨k, p.2.1⟩) k l p (hi _ _) p.2.1 p.2.2)

theorem splitTwo_discont : SplitTwo (discont M).obj V := by
  intro c hc
  let c' : ∀ k l m (p : X), p ∈ V k → p ∈ V l → p ∈ V m → M p := fun k l m p hk hl hm =>
    (show ∀ q : (V k ⊓ V l ⊓ V m : Opens X), M q from c k l m) ⟨p, ⟨hk, hl⟩, hm⟩
  have h : ∀ k l m n p hk hl hm hn, c' k l m p hk hl hm + c' k m n p hk hm hn =
      c' l m n p hl hm hn + c' k l n p hk hl hn := fun k l m n p hk hl hm hn =>
    congrFun (hc k l m n (V k ⊓ V l ⊓ (V m ⊓ V n)) (inf_le_left.trans inf_le_left)
      (inf_le_left.trans inf_le_right) (inf_le_right.trans inf_le_left)
      (inf_le_right.trans inf_le_right) rfl) ⟨p, ⟨hk, hl⟩, hm, hn⟩
  have key : ∀ p : X, (∃ k, p ∈ V k) → ∃ k, p ∈ V k := fun _ h => h
  choose i hi using key
  refine ⟨fun k l => fun p : (V k ⊓ V l : Opens X) =>
    c' (i p ⟨k, p.2.1⟩) k l p (hi _ _) p.2.1 p.2.2, fun k l m => ?_⟩
  refine funext fun p : (V k ⊓ V l ⊓ V m : Opens X) => ?_
  exact eq_sub_of_add_eq (h (i p ⟨k, p.2.1.1⟩) k l m p (hi _ _) p.2.1.1 p.2.1.2 p.2.2).symm

end Discont

/-! ### Direct summands -/

section Retract

variable {ι : Type w'} {V : ι → Opens X}

theorem rsL_app {F G : (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{u}} (f : F ⟶ G) {T T' : Opens X} (i : T' ≤ T)
    (s : F.obj (op T)) : rsL G i ((f.app (op T)).hom s) = (f.app (op T')).hom (rsL F i s) := by
  rw [rsL, rsL, ← AddCommGrpCat.comp_apply, ← AddCommGrpCat.comp_apply, f.naturality]

theorem SplitOne.of_retract {F G : (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{u}} (i : F ⟶ G) (r : G ⟶ F)
    (h : i ≫ r = 𝟙 F) (hG : CentralFiltration.SplitOne G V) : CentralFiltration.SplitOne F V := by
  intro c hc
  obtain ⟨e, he⟩ := hG (fun k l => (i.app _).hom (c k l)) fun k l m => by
    rw [rsL_app, rsL_app, rsL_app, ← map_add, hc]
  have hr : ∀ T (s : F.obj T), (r.app T).hom ((i.app T).hom s) = s := fun T s => by
    rw [← AddCommGrpCat.comp_apply, ← NatTrans.comp_app, h]; rfl
  refine ⟨fun k => (r.app _).hom (e k), fun k l => ?_⟩
  rw [rsL_app, rsL_app, ← map_sub, ← he, hr]

theorem SplitTwo.of_retract {F G : (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{u}} (i : F ⟶ G) (r : G ⟶ F)
    (h : i ≫ r = 𝟙 F) (hG : SplitTwo G V) : SplitTwo F V := by
  intro c hc
  obtain ⟨e, he⟩ := hG (fun k l m => (i.app _).hom (c k l m)) fun k l m n T hk hl hm hn hT => by
    rw [rsL_app, rsL_app, rsL_app, rsL_app, ← map_add, ← map_add, hc k l m n T hk hl hm hn hT]
  have hr : ∀ T (s : F.obj T), (r.app T).hom ((i.app T).hom s) = s := fun T s => by
    rw [← AddCommGrpCat.comp_apply, ← NatTrans.comp_app, h]; rfl
  refine ⟨fun k l => (r.app _).hom (e k l), fun k l m => ?_⟩
  rw [rsL_app, rsL_app, rsL_app, ← map_add, ← map_sub, ← he, hr]

/-- The map of a sheaf into the discontinuous sections of its stalks. -/
noncomputable def toDiscont (F : AbSheaf X) :
    F ⟶ discont fun p => TopCat.Presheaf.stalk (X := TopCat.of X) F.obj p where
  hom :=
    { app := fun T => AddCommGrpCat.ofHom
        { toFun := fun s p => (TopCat.Presheaf.germ (X := TopCat.of X) F.obj T.unop p.1 p.2).hom s
          map_zero' := funext fun _ => map_zero _
          map_add' := fun _ _ => funext fun _ => map_add _ _ _ }
      naturality := fun T T' f => by
        ext s
        refine funext fun p => ?_
        exact TopCat.Presheaf.germ_res_apply (X := TopCat.of X) F.obj f.unop p.1 p.2 s }

instance (F : AbSheaf X) : Mono (toDiscont F) := by
  haveI : ∀ T, Mono ((toDiscont F).hom.app T) := fun T => by
    refine ConcreteCategory.mono_of_injective _ fun s t h => ?_
    exact TopCat.Presheaf.section_ext F.top T.unop s t fun p hp => congrFun h ⟨p, hp⟩
  haveI : Mono (toDiscont F).hom := NatTrans.mono_of_mono_app _
  exact Sheaf.Hom.mono_of_presheaf_mono _ _ _

variable (I : AbSheaf X) [Injective I]

theorem splitOne_of_injective : CentralFiltration.SplitOne I.obj V :=
  SplitOne.of_retract (toDiscont I).hom (Injective.factorThru (𝟙 I) (toDiscont I)).hom
    (congrArg InducedCategory.Hom.hom (Injective.comp_factorThru (𝟙 I) (toDiscont I))) (splitOne_discont _)

theorem splitTwo_of_injective : SplitTwo I.obj V :=
  SplitTwo.of_retract (toDiscont I).hom (Injective.factorThru (𝟙 I) (toDiscont I)).hom
    (congrArg InducedCategory.Hom.hom (Injective.comp_factorThru (𝟙 I) (toDiscont I))) (splitTwo_discont _)

end Retract

end MathlibExt.FibredGerbe
