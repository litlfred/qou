import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6
import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahlerData
import MathlibExt.CrossSevenIsotropy

/-!
# The invariant structure of `S⁶` is unique, step 1 of 9: `fderiv_stabiliser`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.fderiv_stabiliser`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped Manifold ContDiff Topology

open MathlibExt.CrossSeven

/-- The differential at `e₁` of an element of the stabiliser. -/
theorem fderiv_stabiliser {g : G2} (h : G2.lin g e1 = e1) (y : V7 ℝ) :
    fderiv ℝ (charted.move g) 0 (tl y) = tl (G2.lin g y) := by
  have h1 : aff 0 = e1 := by rw [aff, map_zero, add_zero]
  have h2 : G2.lin g (aff 0) 0 ≠ 0 := by rw [h1, h]; simp [e1]
  rw [move_mv, (hasFDerivAt_mv g h2).fderiv]
  change dproj (G2.lin g (aff 0)) (G2.lin g (ins (tl y))) = _
  rw [h1, h, dproj_apply, tl_e1, smul_zero, sub_zero, ins_tl, map_sub, map_smul, h, map_sub,
    map_smul, tl_e1, smul_zero, sub_zero]
  simp [e1]

end QOU.Eightfold.ButruilleNK.S6
