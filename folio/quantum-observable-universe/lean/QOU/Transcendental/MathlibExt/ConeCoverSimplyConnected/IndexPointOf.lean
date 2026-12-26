import MathlibExt.NerveCoverChains
import QOU.Transcendental.MathlibExt.ConeCovering
import QOU.Transcendental.MathlibExt.ConeSimplyConnected

/-!
# ConeCoverSimplyConnected: `index_pointOf`

* `index`: the copy in which a point lies.
* `index_pointOf`

Archimedean step: T3 `index_pointOf`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

namespace copies

variable {Q : Type u} {K L : SSet.{u}}

/-- The copy in which a point lies. -/
noncomputable def index (Q : Type u) (K : SSet.{u}) : toTop.obj (copies Q K) → Q :=
  descFun (fun _ x _ => x.1) fun _ _ _ _ _ => rfl

theorem index_pointOf {n : ℕ} (x : (copies Q K) _⦋n⦌) (t : TopCat.simplex.{u} n) :
    index Q K (pointOf x t) = x.1 := descFun_pointOf _ _ x t

end copies

end SSet
