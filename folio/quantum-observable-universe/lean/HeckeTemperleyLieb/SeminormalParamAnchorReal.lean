import HeckeTemperleyLieb.SeminormalParam
import HeckeTemperleyLieb.HoefsmitRep

/-!
# QOU.SchurWeyl.SeminormalParamAnchorReal — the `S1` anchor

Split out of `QOU/SchurWeyl/SeminormalParam.lean` (bean `qou-j377`).

It identifies the hand-built `(2,1)` matrix `S1` from `HoefsmitRep.lean` with `seminormalBlock` at
the parameter predicted by the axial-distance formula, over any commutative ring in which `q` and
`1 - q⁴` are units.  The anchor is a cross-check of the axial-distance formula against a hand-built
matrix; the Wedderburn theorem does not use it.
-/

namespace QOU.SchurWeyl

open Hecke Matrix

namespace Seminormal

variable {R : Type*} [CommRing R] {q : R}

/-- **Anchor.**  The hand-built `(2,1)` matrix `S1` — constructed in `HoefsmitRep.lean` to
satisfy the braid relation with `S0`, independently of any axial-distance formula — is the
generic block at the parameter this file predicts.  In `[[1,2],[3]]` the entry `2` has
content `1` and `3` has content `-1`, so `σ_1` acts with axial distance `-2`.

The hypothesis on `1 - q⁴` is necessary, not cosmetic: at `q = ±1` the numerator `q - q⁻¹`
and the denominator `1 - q⁴` both vanish, so `seminormalParam q (-2)` evaluates to `0`,
while `S1`'s `(0,0)` entry is `-1 / (2q)`.  That is the Hecke
algebra degenerating to the group algebra, where the seminormal form is not given by this
formula. -/
theorem S1_eq_seminormalParam (hq : IsUnit q) (h4 : IsUnit (1 - q ^ 4)) :
    S1 q (Ring.inverse q)
      = seminormalBlock q (Ring.inverse q) (seminormalParam q (-2)) := by
  have h2 : IsUnit (q ^ 2 + 1) :=
    isUnit_of_mul_isUnit_left (y := 1 - q ^ 2) (by convert h4 using 1; ring)
  have hi := Ring.mul_inverse_cancel q hq
  have hv := Ring.mul_inverse_cancel _ h2
  have hw := Ring.mul_inverse_cancel _ h4
  have hparam : seminormalParam q (-2) = -(Ring.inverse q * Ring.inverse (q ^ 2 + 1)) := by
    rw [seminormalParam, show (-2 : ℤ) * -2 = ((4 : ℕ) : ℤ) by norm_num,
      GenericParameter.rzpow_natCast]
    refine h4.mul_left_cancel ?_
    linear_combination (q - Ring.inverse q) * hw
      + Ring.inverse q * (1 - q ^ 2) * hv - q * hi
  rw [hparam, S1_eq_seminormalBlock hi h2]

end Seminormal

end QOU.SchurWeyl
