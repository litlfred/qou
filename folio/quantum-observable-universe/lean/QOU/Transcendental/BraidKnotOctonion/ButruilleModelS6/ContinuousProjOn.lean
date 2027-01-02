import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.ContinuousUnit

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 24 of 36: `continuous_proj_on`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.continuous_proj_on`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

instance : ConnectedSpace Sphere := by
  have h1 : IsConnected {y : V7 ℝ | y ≠ 0} := isConnected_compl_singleton_of_one_lt_rank (by simp) 0
  have : ConnectedSpace {y : V7 ℝ // y ≠ 0} := isConnected_iff_connectedSpace.mp h1
  refine Function.Surjective.connectedSpace (fun x : Sphere => ⟨⟨x.1, fun h => ?_⟩, unit_self x⟩)
    continuous_unit
  have := x.2
  rw [h, dotProduct_zero] at this
  exact zero_ne_one this

theorem continuous_proj_on : ContinuousOn proj {y : V7 ℝ | 0 < y 0} := fun _ h =>
  (hasFDerivAt_proj (ne_of_gt h)).continuousAt.continuousWithinAt

end QOU.Eightfold.ButruilleNK.S6
