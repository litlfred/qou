import QOU.Transcendental.MathlibExt.ConeNormalisation.PullNormaliseAct

/-!
# The normalisation of the cone of Hermitian squares by a homogeneous function

Let `A` be a real Banach algebra with involution, and `N` a positive smooth function on the cone of
the elements `g g*` with `N(g y g*) = N(g g*) N(y)` and `N(r) = r` for real `r > 0`.  An example is
the `n`-th root of the determinant of a positive definite matrix of size `n`.  The map
`s(y) = N(y)⁻¹ y` is a retraction of the cone onto the subset `N = 1`.  It is compatible with the
action of the units, up to scalars.  So the pullback along `s` maps forms that are invariant under
elements `g` with `N(g g*) = 1` to forms that are invariant under these `g` and under the scalars.

* `HermitianSquares.HomogeneousFunction`: the functions `N`.
* `HermitianSquares.HomogeneousFunction.normalise`: the map `s`.
* `HermitianSquares.HomogeneousFunction.pull_normalise_act`: the compatibility with the action.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.pull_normalise_scalar`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable {A}

namespace HomogeneousFunction

variable (N : HomogeneousFunction A)

variable {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

/-- The pullback along the normalisation is invariant under the scalars. -/
theorem pull_normalise_scalar {r : ℝ} (hr : 0 < r) (η : smoothForms F (cone A) n) :
    pullAct (scalarUnit r hr) (N.pullNormalise η) = N.pullNormalise η :=
  pull_pull _ _ _ _ _ _ (fun y hy => by
    refine (N.normalise_smul hr hy).symm.trans (congrArg N.normalise ?_)
    exact (act_scalarUnit hr y).symm) η

end HomogeneousFunction

end MathlibExt.HermitianSquares
