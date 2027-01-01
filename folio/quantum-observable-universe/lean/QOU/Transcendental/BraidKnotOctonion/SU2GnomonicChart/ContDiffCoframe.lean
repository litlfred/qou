import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.HasFDerivAtCoframe

/-!
# The gnomonic chart of `S³ = SU(2)`, step 17 of 19: `contDiff_coframe`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.contDiff_coframe`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

theorem contDiff_coframe : ContDiff ℝ ∞ coframe := by
  have h0 : ∀ u : V3, (1 : ℝ) + dotL u u ≠ 0 := fun u => by
    have := dot_nonneg u; rw [dotL_apply]; linarith
  exact ((contDiff_const.add (dotL.contDiff.clm_apply contDiff_id)).inv h0).smul
    (contDiff_const.sub crossL.contDiff)

end QOU.Eightfold.ButruilleNK.SU2
