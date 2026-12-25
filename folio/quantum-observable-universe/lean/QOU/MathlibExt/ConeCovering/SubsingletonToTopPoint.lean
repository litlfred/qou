import MathlibExt.NerveCover
import QOU.Transcendental.MathlibExt.DoubleCylinderCovering

/-!
# ConeCovering: `subsingleton_toTop_point`

* `subsingleton_toTop_point`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace SSet

theorem subsingleton_toTop_point : Subsingleton (toTop.{u}.obj Δ[0]) := by
  have : Subsingleton (TopCat.simplex.{u} 0) :=
    ⟨fun s t => (eq_bary s fun i j => by rw [Fin.subsingleton_one.elim i j]).trans
      (eq_bary t fun i j => by rw [Fin.subsingleton_one.elim i j]).symm⟩
  exact (TopCat.homeoOfIso (toTopStdSimplex.{u} 0)).toEquiv.subsingleton

end SSet
