import QOU.Transcendental.MathlibExt.SubdivisionMesh
import MathlibExt.RelativeChains
import Mathlib.AlgebraicTopology.SimplicialSet.Subcomplex

/-!
# SmallChains: `subι`

* `subι`: the inclusion of a subset.
* `small`: the singular simplices whose image lies in a set of the family.
* `contraction`: the straight contraction of the simplex to its first vertex.
-/

open CategoryTheory Opposite Simplicial Limits

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X : TopCat.{u}}

/-- The inclusion of a subset. -/
abbrev subι (U : Set X) : of U ⟶ X := ofHom ⟨Subtype.val, continuous_subtype_val⟩

/-- The singular simplices whose image lies in a set of the family. -/
def small (𝒰 : Set (Set X)) : (toSSet.obj X).Subcomplex where
  obj m := {s | ∃ U ∈ 𝒰, Set.range (toSSetObjEquiv X m s) ⊆ U}
  map θ := by
    rintro s ⟨U, hU, h⟩
    refine ⟨U, hU, ?_⟩
    rintro _ ⟨p, rfl⟩
    exact h ⟨_, rfl⟩

/-- The straight contraction of the simplex to its first vertex. -/
noncomputable def contraction (n : ℕ) : C(unitInterval × simplex.{u} n, simplex.{u} n) where
  toFun := fun p => comb ((simplexHomeo 1).symm (SimplexCategory.toTopObjOneHomeo.symm p.1))
    ![vertices.{u} n 0, p.2]
  continuous_toFun := by
    refine (simplexHomeo n).symm.continuous.comp
      (Continuous.subtype_mk (continuous_pi fun i => ?_) _)
    refine continuous_finset_sum _ fun j _ => Continuous.mul ?_ ?_
    · exact (continuous_apply j).comp (continuous_subtype_val.comp
        (SimplexCategory.toTopObjOneHomeo.symm.continuous.comp continuous_fst))
    · have h : Continuous fun y : simplex.{u} n => y.down.1 i :=
        (continuous_apply i).comp (continuous_subtype_val.comp continuous_uliftDown)
      fin_cases j
      · exact continuous_const
      · exact h.comp continuous_snd

end TopCat
