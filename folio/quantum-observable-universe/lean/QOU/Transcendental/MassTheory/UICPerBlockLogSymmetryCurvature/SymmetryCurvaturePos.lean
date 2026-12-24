import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.MassTheory.UICPerBlockLogPairTerm

/-!
# `UICPerBlockLogSymmetryCurvature`, step 1 of 3: `symmetryCurvature_pos`

Split from `QOU.Transcendental.MassTheory.UICPerBlockLogSymmetryCurvature` so that each module carries one archimedean step
(issue #12834). The file's overview is in `UICPerBlockLogSymmetryCurvature.lean`.

Archimedean step: T3 symmetryCurvature_pos
-/

namespace QOU.Mass.UICPerBlockLogSymmetryCurvature

open QOU.Mass.UICPerBlockLogPairTerm

/-- **The `pn` letter's position forces an anti-valley.** With bond factors `b > 0` and the
additive letters `L = −log b`, if the `pn` factor is at least the midpoint of the `pp` and
`nn` factors — which convention D guarantees via `ChainTraceFactor.deltaPN_nonneg` — and the
`pp` and `nn` factors differ, then `L_pp + L_nn − 2·L_pn > 0`. -/
theorem symmetryCurvature_pos {bpp bpn bnn : ℝ}
    (hpp : 0 < bpp) (hnn : 0 < bnn) (hne : bpp ≠ bnn)
    (hmid : (bpp + bnn) / 2 ≤ bpn) :
    0 < (-Real.log bpp) + (-Real.log bnn) - 2 * (-Real.log bpn) := by
  have hm : (0:ℝ) < (bpp + bnn) / 2 := by linarith
  have hbpn : 0 < bpn := lt_of_lt_of_le hm hmid
  have hsq : (0:ℝ) < (bpp - bnn) ^ 2 :=
    lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 (sub_ne_zero.mpr hne)))
  have hstep : bpp * bnn < bpn ^ 2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hmid)
      (by linarith : (0:ℝ) ≤ bpn + (bpp + bnn) / 2)]
  have hlog : Real.log (bpp * bnn) < Real.log (bpn ^ 2) :=
    Real.log_lt_log (by positivity) hstep
  rw [Real.log_mul hpp.ne' hnn.ne', Real.log_pow] at hlog
  push_cast at hlog
  linarith

end QOU.Mass.UICPerBlockLogSymmetryCurvature
