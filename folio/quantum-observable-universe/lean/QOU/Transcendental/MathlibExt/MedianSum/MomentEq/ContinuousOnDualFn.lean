import QOU.Transcendental.MathlibExt.MedianSum.MomentEq.NormDualFnLe

/-!
# Moments and the Dirichlet series of the second expansion: `continuousOn_dualFn`

A step of `MomentEq`.

Archimedean step: T2 continuousOn_dualFn
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology Asymptotics

namespace MathlibExt.MedianSum

theorem continuousOn_dualFn {G : ℂ → ℂ} (hG : RayDecay G) (p : ℝ) :
    ContinuousOn (dualFn G p) (Ioi 0) := fun s hs => by
  have hs' : (0 : ℝ) < s := hs
  have hz : ContinuousAt (zs (Real.pi / 2)) s := by
    unfold zs
    exact (continuous_ofReal.continuousAt.comp (Real.continuousAt_log hs'.ne').neg).add
      continuousAt_const
  refine (ContinuousAt.mul ?_ ?_).continuousWithinAt
  · refine ContinuousAt.comp (g := G) (f := fun s => exp (zs (Real.pi / 2) s)) ?_
      (continuous_exp.continuousAt.comp hz)
    refine (hG.holo _ ?_).continuousAt
    rw [exp_im, im_zs]; simp [Real.exp_pos]
  · exact continuous_exp.continuousAt.comp (continuousAt_const.mul hz)

end MathlibExt.MedianSum
