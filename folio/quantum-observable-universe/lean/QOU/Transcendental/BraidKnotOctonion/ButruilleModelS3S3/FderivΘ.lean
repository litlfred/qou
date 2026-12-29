import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.ΘZero

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 15 of 16: `fderiv_Θ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.fderiv_Θ`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

theorem fderiv_Θ (a v : E6) :
    fderiv ℝ Θ 0 a v = blocks.symm (tht crossProduct (blocks a) (blocks v)) := by
  have hc : HasFDerivAt coframe (-crossL) 0 := by
    rw [← fderiv_coframe]
    exact (contDiff_coframe.differentiable (by simp) 0).hasFDerivAt
  have k1 : HasFDerivAt (fun u : E6 => (blocks u).1)
      ((ContinuousLinearMap.fst ℝ V3 V3).comp (blocks : E6 →L[ℝ] V3 × V3)) 0 :=
    ((ContinuousLinearMap.fst ℝ V3 V3).comp (blocks : E6 →L[ℝ] V3 × V3)).hasFDerivAt
  have k2 : HasFDerivAt (fun u : E6 => (blocks u).2)
      ((ContinuousLinearMap.snd ℝ V3 V3).comp (blocks : E6 →L[ℝ] V3 × V3)) 0 :=
    ((ContinuousLinearMap.snd ℝ V3 V3).comp (blocks : E6 →L[ℝ] V3 × V3)).hasFDerivAt
  have h1 := (HasFDerivAt.comp (0 : E6) (g := coframe) (by simpa using hc) k1).clm_apply
    (hasFDerivAt_const (blocks v).1 0)
  have h2 := (HasFDerivAt.comp (0 : E6) (g := coframe) (by simpa using hc) k2).clm_apply
    (hasFDerivAt_const (blocks v).2 0)
  have h3 := blocks.symm.hasFDerivAt.comp (0 : E6) (h1.prodMk h2)
  have h4 := ((contDiff_Θ.differentiable (by simp) 0).hasFDerivAt).clm_apply
    (hasFDerivAt_const v 0)
  have h5 := DFunLike.congr_fun (h4.unique h3) a
  simpa [tht, crossL_apply] using h5

end QOU.Eightfold.ButruilleNK.SU2
