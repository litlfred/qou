import QOU.Transcendental.MathlibExt.SingularPi.LoopMapConst

/-!
# SingularPi: `loopIso_natural`

* `loopIso_natural`

Archimedean step: T3 `loopIso_natural`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {n : ℕ} {X Y Z : TopCat.{u}}

theorem loopIso_natural (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) (a : KanPi (singVertex x) (n + 1)) :
    loopIso Y y n (kanMap f h (n + 1) a) =
      kanMap (loopMap f h) (loopMap_const f h) n (loopIso X x n a) := by
  subst h
  exact loopIso_naturality f n a

end TopCat
