import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.HelicityPushVFPullPot

/-!
# `KhesinHelicityR3`, step 23 of 25: `contDiff_pullPot`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T1 contDiff_pullPot
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
open MeasureTheory

namespace VolDiffeo

variable (φ : VolDiffeo)

theorem contDiff_pullPot {A : E3 → E3} (hA : ContDiff ℝ 1 A) : ContDiff ℝ 1 (φ.pullPot A) := by
  have hψ1 : ContDiff ℝ 1 φ.invFun := φ.contDiff_invFun.of_le (by norm_num)
  have hDψ : ContDiff ℝ 1 (fderiv ℝ φ.invFun) := φ.contDiff_invFun.fderiv_right (by norm_num)
  refine contDiff_pi.2 fun k => ?_
  have hcol : ContDiff ℝ 1 (fun z => fderiv ℝ φ.invFun z (e k)) := hDψ.clm_apply contDiff_const
  simp only [pullPot, pullCov, dotProduct]
  exact ContDiff.sum fun i _ =>
    (contDiff_pi.1 (hA.comp hψ1) i).mul (contDiff_pi.1 hcol i)

end VolDiffeo
end QOU.FluidDynamics.KhesinHelicityR3
