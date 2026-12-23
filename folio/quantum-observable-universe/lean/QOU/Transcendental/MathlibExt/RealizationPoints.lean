import QOU.Transcendental.MathlibExt.Subdivision
import Mathlib.AlgebraicTopology.SimplicialSet.Degenerate
import Mathlib.Topology.Category.TopCat.Adjunctions

/-!
# Points of the realization of a simplicial set

* `SSet.pointOf x t`: the point of `|K|` with simplex `x` and coordinates `t`.
* `SSet.descTop`: a continuous map out of `|K|` from compatible continuous maps on the simplices.
* `SSet.exists_pointOf`: every point is of this form.
* `SSet.isClosed_iff`: a subset of `|K|` is closed if and only if its preimage in each simplex is.
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m : ℕ}

/-- A simplex of the singular simplicial set, as a map. -/
def ofSing {Y : TopCat.{u}} (s : (toSSet.obj Y) _⦋n⦌) : simplex.{u} n ⟶ Y := s.down

/-- The characteristic map of a simplex. -/
noncomputable def charMap (x : K _⦋n⦌) : simplex.{u} n ⟶ toTop.obj K :=
  ((sSetTopAdj.unit.app K).app (op ⦋n⦌) x).down

/-- The point of the realization with simplex `x` and coordinates `t`. -/
noncomputable def pointOf (x : K _⦋n⦌) (t : simplex.{u} n) : toTop.obj K := charMap x t

theorem charMap_map (θ : ⦋m⦌ ⟶ ⦋n⦌) (x : K _⦋n⦌) :
    charMap (K.map θ.op x) = SimplexCategory.toTop.map θ ≫ charMap x :=
  congrArg ULift.down (congrFun ((sSetTopAdj.unit.app K).naturality θ.op) x)

theorem pointOf_map (θ : ⦋m⦌ ⟶ ⦋n⦌) (x : K _⦋n⦌) (t : simplex.{u} m) :
    pointOf (K.map θ.op x) t = pointOf x (SimplexCategory.toTop.map θ t) :=
  ConcreteCategory.congr_hom (charMap_map θ x) t

theorem toTop_map_pointOf (f : K ⟶ L) (x : K _⦋n⦌) (t : simplex.{u} n) :
    toTop.map f (pointOf x t) = pointOf (f.app _ x) t := by
  have h := congrFun (congrArg (fun g => NatTrans.app g (op ⦋n⦌)) (sSetTopAdj.unit.naturality f)) x
  exact ConcreteCategory.congr_hom (congrArg ULift.down h).symm t

/-- A map out of the realization, from a map to the singular simplicial set. -/
noncomputable def descTop {Y : TopCat.{u}} (g : K ⟶ toSSet.obj Y) : toTop.obj K ⟶ Y :=
  (sSetTopAdj.homEquiv K Y).symm g

theorem descTop_pointOf {Y : TopCat.{u}} (g : K ⟶ toSSet.obj Y) (x : K _⦋n⦌) (t : simplex.{u} n) :
    descTop g (pointOf x t) =
      ofSing (g.app (op ⦋n⦌) x) t := by
  have h : sSetTopAdj.unit.app K ≫ toSSet.map (descTop g) = g := by
    exact (sSetTopAdj.homEquiv_unit K Y _).symm.trans (Equiv.apply_symm_apply _ _)
  have := congrFun (congrArg (fun a => NatTrans.app a (op ⦋n⦌)) h) x
  exact ConcreteCategory.congr_hom (congrArg ULift.down this) t

/-- Maps out of the realization agree if they agree on the simplices. -/
theorem toTop_hom_ext {Y : TopCat.{u}} {f g : toTop.obj K ⟶ Y}
    (h : ∀ n (x : K _⦋n⦌) t, f (pointOf x t) = g (pointOf x t)) : f = g := by
  apply (sSetTopAdj.homEquiv K Y).injective
  ext m x
  refine ULift.ext _ _ (TopCat.hom_ext (ContinuousMap.ext fun t => ?_))
  rw [Adjunction.homEquiv_unit, Adjunction.homEquiv_unit]
  exact h m.unop.len x t

/-- Any function, as a continuous map to a space with the trivial topology. -/
def toTrivial {X : TopCat.{u}} {S : Type u} (f : X → S) : X ⟶ TopCat.trivial.obj S :=
  TopCat.adj₂.homEquiv X S f

theorem toTrivial_apply {X : TopCat.{u}} {S : Type u} (f : X → S) (x : X) : toTrivial f x = f x :=
  rfl

/-- A function on the realization, from a compatible family of functions on the simplices. -/
noncomputable def descFun {S : Type u} (g : ∀ n, K _⦋n⦌ → simplex.{u} n → S)
    (hg : ∀ m n (θ : ⦋m⦌ ⟶ ⦋n⦌) x t, g m (K.map θ.op x) t = g n x (SimplexCategory.toTop.map θ t)) :
    toTop.obj K → S :=
  descTop (Y := TopCat.trivial.obj S)
    { app := fun m x => (⟨toTrivial (g m.unop.len x)⟩ :
        ULift (simplex.{u} m.unop.len ⟶ TopCat.trivial.obj S))
      naturality := fun m m' θ => by
        funext x
        exact ULift.ext _ _ (TopCat.hom_ext (ContinuousMap.ext fun t =>
          hg m'.unop.len m.unop.len θ.unop x t)) }

theorem descFun_pointOf {S : Type u} (g : ∀ n, K _⦋n⦌ → simplex.{u} n → S) (hg) (x : K _⦋n⦌)
    (t : simplex.{u} n) : descFun g hg (pointOf x t) = g n x t := descTop_pointOf _ x t

/-- Every point of the realization lies in a simplex. -/
theorem exists_pointOf (p : toTop.obj K) : ∃ (n : ℕ) (x : K _⦋n⦌) (t : simplex.{u} n),
    pointOf x t = p := by
  let S := ULift.{u} Prop
  have h : toTrivial (S := S) (fun p : toTop.obj K =>
      ⟨∃ (n : ℕ) (x : K _⦋n⦌) (t : simplex.{u} n), pointOf x t = p⟩) =
      toTrivial fun _ => ⟨True⟩ :=
    toTop_hom_ext fun n x t => congrArg ULift.up (eq_true ⟨n, x, t, rfl⟩)
  exact of_eq_true (congrArg ULift.down (ConcreteCategory.congr_hom h p))

/-- A subset of the realization is open if and only if its preimage in each simplex is open. -/
theorem isOpen_iff (U : Set (toTop.obj K)) :
    IsOpen U ↔ ∀ n (x : K _⦋n⦌), IsOpen (pointOf x ⁻¹' U) := by
  constructor
  · exact fun h n x => h.preimage (charMap x).hom.continuous
  · intro h
    let Y : TopCat.{u} := of (ULift.{u} Prop)
    let g : K ⟶ toSSet.obj Y :=
      { app := fun m x => (⟨ofHom (Y := ULift.{u} Prop)
            ⟨fun t => ⟨pointOf (n := m.unop.len) x t ∈ U⟩,
            continuous_uliftUp.comp (continuous_Prop.mpr (h m.unop.len x))⟩⟩ :
            ULift (simplex.{u} m.unop.len ⟶ Y))
        naturality := fun m m' θ => by
          funext x
          refine ULift.ext _ _ (TopCat.hom_ext (ContinuousMap.ext fun t => ?_))
          exact congrArg (fun p => ULift.up (p ∈ U))
            (pointOf_map (m := m'.unop.len) (n := m.unop.len) θ.unop x t) }
    have e : U = {p | (descTop g p).down} := by
      ext p
      obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
      exact iff_of_eq (congrArg ULift.down (descTop_pointOf g x t)).symm
    rw [e]
    exact continuous_Prop.mp (continuous_uliftDown.comp (descTop g).hom.continuous)

/-- A subset of the realization is closed if and only if its preimage in each simplex is closed. -/
theorem isClosed_iff (C : Set (toTop.obj K)) :
    IsClosed C ↔ ∀ n (x : K _⦋n⦌), IsClosed (pointOf x ⁻¹' C) := by
  simp only [← isOpen_compl_iff, isOpen_iff, Set.preimage_compl]

end SSet
