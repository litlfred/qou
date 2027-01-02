import QOU.MathlibExt.RealizationPoints.ExistsPointOf

/-!
# RealizationPoints: `isOpen_iff`

* `isOpen_iff`: a subset of the realization is open if and only if its preimage in each simplex is
  open.

Archimedean step: T3 `isOpen_iff`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m : ℕ}

/-- A subset of the realization is open if and only if its preimage in each simplex is open. -/
theorem isOpen_iff (U : Set (toTop.obj K)) :
    IsOpen U ↔ ∀ n (x : K _⦋n⦌), IsOpen (pointOf x ⁻¹' U) := by
  constructor
  · exact fun h n x => h.preimage (charMap x).hom.continuous
  · intro h
    let Y : TopCat.{u} := of (ULift.{u} Prop)
    let g : K ⟶ toSSet.obj Y :=
      { app := fun m => TypeCat.ofHom fun x => (⟨ofHom (Y := ULift.{u} Prop)
            ⟨fun t => ⟨pointOf (n := m.unop.len) x t ∈ U⟩,
            continuous_uliftUp.comp (continuous_Prop.mpr (h m.unop.len x))⟩⟩ :
            ULift (simplex.{u} m.unop.len ⟶ Y))
        naturality := fun m m' θ => by
          refine ConcreteCategory.hom_ext _ _ fun x => ?_
          refine ULift.ext (TopCat.hom_ext (ContinuousMap.ext fun t => ?_))
          exact congrArg (fun p => ULift.up (p ∈ U))
            (pointOf_map (m := m'.unop.len) (n := m.unop.len) θ.unop x t) }
    have e : U = {p | (descTop g p).down} := by
      ext p
      obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
      exact iff_of_eq (congrArg ULift.down (descTop_pointOf g x t)).symm
    rw [e]
    exact continuous_Prop.mp (continuous_uliftDown.comp (descTop g).hom.continuous)

end SSet
