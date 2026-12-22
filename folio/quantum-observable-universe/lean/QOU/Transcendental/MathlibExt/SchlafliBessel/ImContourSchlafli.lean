/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasDerivAtLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasSumContourSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasSumOfEq
import QOU.Transcendental.MathlibExt.SchlafliBessel.ImContourHankel

/-!
# `im_contour_schlafli`

Part of the proof of Johansson's Lemma 3.9: Schläfli's integral. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `im_contour_schlafli`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

/-- **Schläfli's integral**: `Im ∮ exp(r sinh w − ν w) dw = π J_ν(r)`. -/
theorem im_contour_schlafli {r ν : ℝ} (hr : 0 < r) (hν : 0 ≤ ν) :
    (contour (schlafli r ν)).im = Real.pi * besselJ ν r := by
  have ha : 0 < r / 2 := by linarith
  refine (Complex.hasSum_im (hasSum_contour_schlafli hr ν)).unique ?_
  refine hasSum_of_eq ((besselJ_hasSum ν r).mul_left Real.pi) fun k => ?_
  rw [Complex.im_ofReal_mul, im_contour_hankel ha (by positivity), Real.rpow_add ha,
    Real.rpow_natCast, besselSeriesTerm, show (k : ℝ) + ν + 1 = ν + k + 1 by ring,
    neg_pow (r / 2), neg_pow ((r / 2) ^ 2), ← pow_mul, two_mul, pow_add]
  ring

end MathlibExt.BesselAiry
