import QOU.Transcendental.Core.JacobiThetaLocatedCut.ExistsNormThetaPartialSubLe
import QOU.Transcendental.Core.JacobiThetaLocatedCut.JacobiThetaReConvergesTo
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.CutLimit
import QOU.Transcendental.MathlibExt.QPochhammerTheta

/-!
# `JacobiThetaLocatedCut`, step 6 of 7: `jacobiTheta_im_convergesTo`

Split from `QOU.Transcendental.Core.JacobiThetaLocatedCut` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 jacobiTheta_im_convergesTo
-/

namespace QOU.Transcendental.JacobiThetaLocatedCut
open QOU.Core.LawvereCut QOU.Core.CutLimit MathlibExt.QPochhammerTheta
variable {t q : ℂ}

/-- **`Im θ(t; q)` is a located cut, by the geometric rate.** -/
theorem jacobiTheta_im_convergesTo (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    ConvergesTo (fun n => (thetaPartial t q n).im) (jacobiTheta t q).im := by
  obtain ⟨K, hK⟩ := exists_norm_thetaPartial_sub_le ht hq0 hq
  refine convergesTo_of_geometric (C := 2 / (1 - ‖q‖)) (K₀ := K) (norm_nonneg q) hq
    fun n hn => ?_
  rw [← Complex.sub_im]
  refine (Complex.abs_im_le_norm _).trans ((hK n hn).trans (le_of_eq ?_))
  ring

end QOU.Transcendental.JacobiThetaLocatedCut
