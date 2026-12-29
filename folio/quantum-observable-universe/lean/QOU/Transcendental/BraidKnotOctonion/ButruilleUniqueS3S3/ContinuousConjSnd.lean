import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3.ContMDiffOfLinear

/-!
# Step 6 of 9: `continuous_conjSnd`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.continuous_conjSnd`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped Manifold ContDiff Topology
open MathlibExt.DotCross MathlibExt.CrossSquare MathlibExt.LeftInvariantNK

/-- Conjugation by `u` in the second factor. -/
def conjSnd (u : SU 2) : SS →* SS where
  toFun p := (p.1, u * p.2 * u⁻¹)
  map_one' := by simp
  map_mul' p q := Prod.ext rfl (by simp [mul_assoc])

theorem continuous_conjSnd (u : SU 2) : Continuous (conjSnd u) :=
  continuous_fst.prodMk ((continuous_const.mul continuous_snd).mul continuous_const)

end QOU.Eightfold.ButruilleNK.SU2
