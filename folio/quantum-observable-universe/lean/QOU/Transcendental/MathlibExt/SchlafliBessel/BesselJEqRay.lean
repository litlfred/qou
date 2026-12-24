/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.ImContourEqRay
import QOU.Transcendental.MathlibExt.SchlafliBessel.ImContourSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegrableOnSchlafliLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.RayLenPos
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh

/-!
# `besselJ_eq_ray`

Part of the proof of Johansson's Lemma 3.9: Schläfli's integral on the bent contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `besselJ_eq_ray`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem besselJ_eq_ray {r ν x : ℝ} (hr : 0 < r) (hν : 0 ≤ ν) (hx : 0 ≤ x) :
    Real.pi * besselJ ν r = ((∫ u in (0 : ℝ)..rayLen, schlafli r ν (x + u * rayDir) * rayDir) +
      ∫ y in Ioi (x + rayLen / 2), schlafli r ν (y + Real.pi * I)).im := by
  rw [← im_contour_schlafli hr hν]
  refine im_contour_eq_ray ?_ (fun y => ?_) (integrableOn_schlafli_line hr hν) hx
  · unfold schlafli; fun_prop
  · have : schlafli r ν y = (Real.exp (r * Real.sinh y - ν * y) : ℂ) := by
      rw [schlafli]; push_cast; rfl
    rw [this, Complex.ofReal_im]

end MathlibExt.BesselAiry
