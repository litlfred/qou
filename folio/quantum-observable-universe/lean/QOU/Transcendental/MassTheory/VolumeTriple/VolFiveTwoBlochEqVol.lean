import QOU.Transcendental.MassTheory.VolumeTriple.VolFiveTwoBlochEq
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.VOL52EqDilog
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.FiveTwoShapeCubic
import QOU.Transcendental.MassTheory.BlochWignerSymmetry
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance
import QOU.Transcendental.MassTheory.BlochRigidity.Reflection
import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDConj

/-!
# The two forms of the volume constant of the knot `5₂`

`volFiveTwoBloch` is three times the Bloch–Wigner function at a root of `X³ − X² + 1`. `VOL_5_2`, the volume of the knot complement, is
three times its value at a root `y` of `X³ − 2X² + 3X − 1`. With `w = 1 − ȳ` the number `1 − 1/w` is a root of the first cubic, and
the symmetries of the function show that the two values agree.

Archimedean step: T3 volFiveTwoBloch_eq_vol
-/

set_option autoImplicit false

namespace QOU.Transcendental.VolumeTriple

open Complex BlochWignerLobachevsky QOU.Knot.FiveTwoVolume QOU.Archimedean.FiveTermProof

/-- **The two constants agree:** `volFiveTwoBloch` is the hyperbolic volume `VOL_5_2` of the complement of `5₂`. -/
theorem volFiveTwoBloch_eq_vol : Volumes.volFiveTwoBloch = VOL_5_2 := by
  have im := fiveTwoShape_im_pos
  obtain ⟨w, hw⟩ : ∃ w, w = 1 - (starRingEnd ℂ) fiveTwoShape := ⟨_, rfl⟩
  have wi : 0 < w.im := by rw [hw]; simpa using im
  have w0 : w ≠ 0 := by rintro rfl; simp at wi
  have w1 : w ≠ 1 := by rintro rfl; simp at wi
  have cw : w ^ 3 - w ^ 2 + 2 * w - 1 = 0 := by
    have := congrArg (starRingEnd ℂ) fiveTwoShape_cubic
    simp only [map_add, map_sub, map_mul, map_pow, map_one, map_zero, map_ofNat] at this
    rw [hw]; linear_combination -this
  have zi : 0 < (1 - 1 / w).im := by
    rw [one_div, sub_im, one_im, inv_im, zero_sub, neg_div, neg_neg]
    exact div_pos wi (normSq_pos.2 w0)
  rw [volFiveTwoBloch_eq (z := 1 - 1 / w) ?_ zi, QOU.Archimedean.BlochWigner_lob_mobius_cycle w w0 w1, VOL_5_2, ← blochD_eq_lob wi, hw,
    blochD_one_sub, blochD_conj, neg_neg, blochD_eq_lob im]
  rw [QOU.Core.FiveTwoSaddleCubic.fiveTwoShapeCubic]; field_simp; linear_combination cw

end QOU.Transcendental.VolumeTriple
