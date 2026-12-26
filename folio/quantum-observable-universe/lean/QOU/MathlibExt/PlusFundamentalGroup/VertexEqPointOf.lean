import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.SegPointEqOfOne

/-!
# PlusFundamentalGroup: `vertex_eq_pointOf`

* `vertex_eq_pointOf`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}}

theorem vertex_eq_pointOf (v : K _⦋0⦌) (t : simplex.{u} 0) : vertex K v = pointOf v t :=
  congrArg (charMap v) (Subsingleton.elim (α := simplex.{u} 0) _ _)

end SSet
