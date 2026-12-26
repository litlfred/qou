import QOU.MathlibExt.PlusFundamentalGroup.VertexEqPointOf

/-!
# PlusFundamentalGroup: `map_edgePath`

* `edgePath`: the path in the realization given by a simplex of dimension one, from its last
  vertex to its first.
* `map_edgePath`

Archimedean step: T3 `map_edgePath`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}}

/-- The path in the realization given by a simplex of dimension one, from its last vertex to its first. -/
noncomputable def edgePath (x : K _⦋1⦌) {a b : K _⦋0⦌} (ha : K.δ 0 x = a) (hb : K.δ 1 x = b) :
    Path (vertex K a) (vertex K b) where
  toFun s := pointOf x (segPoint s)
  continuous_toFun := (charMap x).hom.continuous.comp continuous_segPoint
  source' := by
    subst ha
    refine Eq.trans ?_ (vertex_eq_pointOf _ (vertices 0 0)).symm
    refine Eq.trans ?_ (pointOf_map (SimplexCategory.δ 0) x (vertices 0 0)).symm
    exact congrArg (pointOf x) (segPoint_eq_of_zero (push_δ_self (0 : Fin 2) _)).symm
  target' := by
    subst hb
    refine Eq.trans ?_ (vertex_eq_pointOf _ (vertices 0 0)).symm
    refine Eq.trans ?_ (pointOf_map (SimplexCategory.δ 1) x (vertices 0 0)).symm
    exact congrArg (pointOf x) (segPoint_eq_of_one (push_δ_self (1 : Fin 2) _)).symm

theorem map_edgePath (f : K ⟶ L) (x : K _⦋1⦌) {a b : K _⦋0⦌} (ha : K.δ 0 x = a) (hb : K.δ 1 x = b)
    (s : unitInterval) : toTop.map f (edgePath x ha hb s) = pointOf (f.app _ x) (segPoint s) :=
  toTop_map_pointOf f x _

end SSet
