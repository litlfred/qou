/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh

/-!
# `norm_rayDir`

Part of the proof of Johansson's Lemma 3.9: Schläfli's integral on the bent contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `norm_rayDir`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem norm_rayDir : ‖rayDir‖ = 1 := by
  rw [Complex.norm_def, Complex.normSq_apply, rayDir]
  have h : √3 / 2 * (√3 / 2) = 3 / 4 := by
    rw [div_mul_div_comm, Real.mul_self_sqrt (by norm_num)]; norm_num
  simp only [h]
  norm_num

end MathlibExt.BesselAiry
