import QOU.Transcendental.MassTheory.HyperbolicVolumeInversion

/-!
# `HyperbolicVolumeInversion`, step 1 of 4: `hasFDerivAt_inversion`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeInversion` so that each module carries one archimedean step.
The file's overview is in `HyperbolicVolumeInversion.lean`. Statement and proof unchanged.

Archimedean step: T3 hasFDerivAt_inversion
-/

namespace QOU.Archimedean.HyperbolicVolume
open MeasureTheory Set

theorem hasFDerivAt_inversion {x : Fin 3 → ℝ} (hx : nsq x ≠ 0) :
    HasFDerivAt inversion (inversionDeriv x) x := by
  have hfun : (inversion : (Fin 3 → ℝ) → Fin 3 → ℝ) = fun y => (nsq y)⁻¹ • y := by
    funext y; simp only [inversion, Ring.inverse_eq_inv']
  rw [hfun]
  have hinv : HasFDerivAt (fun y => (nsq y)⁻¹)
      ((ContinuousLinearMap.smulRight (1 : ℝ →L[ℝ] ℝ) (-(nsq x ^ 2)⁻¹)).comp
        ((2 : ℝ) • ip x)) x :=
    (hasFDerivAt_inv hx).comp x (hasFDerivAt_nsq x)
  have hs := hinv.fun_smul (hasFDerivAt_id x)
  refine hs.congr_fderiv ?_
  ext h i
  simp [inversionDeriv, ip]
  ring

end QOU.Archimedean.HyperbolicVolume
