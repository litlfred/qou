import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.HasFDerivAtΘ

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 13 of 16: `contDiff_Θ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.contDiff_Θ`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

theorem contDiff_Θ : ContDiff ℝ ∞ Θ := by
  have h1 : ContDiff ℝ ∞ fun u : E6 => coframe (blocks u).1 :=
    contDiff_coframe.comp (contDiff_fst.comp blocks.contDiff)
  have h2 : ContDiff ℝ ∞ fun u : E6 => coframe (blocks u).2 :=
    contDiff_coframe.comp (contDiff_snd.comp blocks.contDiff)
  exact contDiff_const.clm_comp
    (((ContinuousLinearMap.prodMapL ℝ V3 V3 V3 V3).contDiff.comp (h1.prodMk h2)).clm_comp
      contDiff_const)

end QOU.Eightfold.ButruilleNK.SU2
