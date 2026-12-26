import QOU.Transcendental.MathlibExt.SingularPi.ExistsCubeIso

/-!
# SingularPi: `arcClass_trans`

* `arcClass`: the class of a cube, as a one-dimensional sphere in the space of cubes of lower
  dimension.
* `arcClass_trans`

Archimedean step: T3 `arcClass_trans`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {n : ℕ} {X Y Z : TopCat.{u}}

variable {N : Type} [DecidableEq N] {x : X}

/-! ### The comparison in dimension one -/

/-- The class of a cube, as a one-dimensional sphere in the space of cubes of lower dimension. -/
noncomputable def arcClass (i : N) (p : GenLoop N X x) :
    KanPi (singVertex (constCube (N := { j // j ≠ i }) (x := x))) 0 :=
  KanPi.mk (arc (Z := cubeSpace { j // j ≠ i } X x) (GenLoop.toLoop i p))

theorem arcClass_trans (i : N) (p q : GenLoop N X x) :
    arcClass i (GenLoop.transAt i q p) = arcClass i p * arcClass i q := by
  refine Eq.symm (KanPi.isProd_iff.mp ?_)
  rw [← GenLoop.fromLoop_trans_toLoop, GenLoop.to_from]
  exact arc_trans _ _

end TopCat
