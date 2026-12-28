import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3.SndMapApply

/-!
# Uniqueness of the invariant nearly Kähler structure on `S³ × S³`, step 8 of 9: `conjSnd_chart`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.conjSnd_chart`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped Manifold ContDiff Topology
open MathlibExt.DotCross MathlibExt.CrossSquare MathlibExt.LeftInvariantNK

theorem conjSnd_chart {u : SU 2} {ρ : V3 →ₗ[ℝ] V3}
    (hu : ∀ p, re (u * p * u⁻¹) = re p ∧ im (u * p * u⁻¹) = ρ (im p)) (v : E6) :
    pairChart (conjSnd u (pairChart.symm v)) = sndMap ρ v := by
  rw [pairChart_apply, pairChart_symm, sndMap_apply]
  congr 1
  refine Prod.ext (gnomonic.right_inv (Set.mem_univ _)) ?_
  change (re (u * gnomonic.symm (blocks v).2 * u⁻¹))⁻¹ • im (u * gnomonic.symm (blocks v).2 * u⁻¹) =
    ρ (blocks v).2
  rw [(hu _).1, (hu _).2, ← map_smul]
  exact congrArg ρ (gnomonic.right_inv (Set.mem_univ _))

end QOU.Eightfold.ButruilleNK.SU2
