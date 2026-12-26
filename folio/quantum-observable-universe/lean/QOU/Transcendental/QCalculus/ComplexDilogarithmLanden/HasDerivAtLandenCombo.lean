import QOU.Transcendental.QCalculus.ComplexDilogarithmLanden.ArgNePiOfSlitPlane
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv
import QOU.Core.DilogArgumentMaps

/-!
# `ComplexDilogarithmLanden`, step 4 of 6: `hasDerivAt_landenCombo`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmLanden` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T1 hasDerivAt_landenCombo
-/

namespace QOU.MathlibExt
open Complex

/-- **The Landen combination is locally constant.**

`d/dz [Li₂(z) + Li₂(z/(z−1)) + ½·log(1−z)²] = 0`. The `slitPlane` hypothesis is
where the branch is pinned: without it `log(1 − z/(z−1))` need not be
`−log(1−z)`, and the cancellation fails. -/
theorem hasDerivAt_landenCombo {z : ℂ} (hz : z ∈ notCut) (hz0 : z ≠ 0)
    (hz1 : z - 1 ≠ 0)
    (hu : z / (z - 1) ∈ notCut) (hu0 : z / (z - 1) ≠ 0)
    (hslit : 1 - z ∈ Complex.slitPlane) :
    HasDerivAt (fun w : ℂ => cLiTwoExt w + cLiTwoExt (w / (w - 1))
      + Complex.log (1 - w) ^ 2 / 2) 0 z := by
  have h1sub : (1 : ℂ) - z ≠ 0 := fun h => hz1 (by linear_combination -h)
  have d1 : HasDerivAt cLiTwoExt (-(Complex.log (1 - z) / z)) z :=
    hasDerivAt_cLiTwoExt' hz hz0
  have dsub : HasDerivAt (fun w : ℂ => 1 - w) (-1) z := by
    simpa using (hasDerivAt_const z (1 : ℂ)).fun_sub (hasDerivAt_id' z)
  have dlog : HasDerivAt (fun w : ℂ => Complex.log (1 - w)) (-(1 - z)⁻¹) z := by
    have h := (Complex.hasDerivAt_log hslit).comp z dsub
    exact h.congr_deriv (by simp)
  have d3 : HasDerivAt (fun w : ℂ => Complex.log (1 - w) ^ 2 / 2)
      (-(Complex.log (1 - z) * (1 - z)⁻¹)) z := by
    have h := (dlog.pow 2).div_const 2
    refine h.congr_deriv ?_
    ring
  have hlogu : Complex.log (1 - z / (z - 1)) = -Complex.log (1 - z) := by
    have hl : 1 - z / (z - 1) = (1 - z)⁻¹ := by
      simpa only [Ring.inverse_eq_inv, div_eq_mul_inv] using one_sub_landen hz1.isUnit
    rw [hl, Complex.log_inv _ (arg_ne_pi_of_slitPlane hslit)]
  have d2raw := (hasDerivAt_cLiTwoExt' hu hu0).comp z (hasDerivAt_landenArg hz1)
  have d2 : HasDerivAt (fun w : ℂ => cLiTwoExt (w / (w - 1)))
      (-(Complex.log (1 - z) / (z * (z - 1)))) z := by
    refine d2raw.congr_deriv ?_
    rw [hlogu]
    field_simp
  have hsum := (d1.add d2).add d3
  refine hsum.congr_deriv ?_
  field_simp
  ring
end QOU.MathlibExt
