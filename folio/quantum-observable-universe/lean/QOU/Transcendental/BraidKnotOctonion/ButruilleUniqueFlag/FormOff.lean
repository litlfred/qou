import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag.FormVal

/-!
# The invariant nearly Kähler structure of `SU(3)/U(1)²` is unique, step 4 of 11: `form_off`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.form_off`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

theorem form_off {B : E6 →L[ℝ] E6 →L[ℝ] ℝ} {i j : Fin 3} {z w : ℂ}
    (h : B (inC i (-1 * z)) (inC j (1 * w)) = B (inC i z) (inC j w)) :
    B (inC i z) (inC j w) = 0 := by
  rw [neg_one_mul, one_mul, map_neg, map_neg, ContinuousLinearMap.neg_apply] at h
  linarith

end QOU.Eightfold.ButruilleNK.Flag
