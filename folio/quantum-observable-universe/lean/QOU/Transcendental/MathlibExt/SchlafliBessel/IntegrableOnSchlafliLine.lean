/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.ExpLineLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormSchlafliLine

/-!
# `integrableOn_schlafli_line`

Part of the proof of Johansson's Lemma 3.9: Schläfli's integral on the bent contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `integrableOn_schlafli_line`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem integrableOn_schlafli_line {r ν : ℝ} (hr : 0 < r) (hν : 0 ≤ ν) :
    IntegrableOn (fun x : ℝ => schlafli r ν (x + Real.pi * I)) (Ioi 0) := by
  refine (exp_neg_integrableOn_Ioi 0 hr).mono'
    ((by fun_prop : Continuous _).aestronglyMeasurable)
    ((ae_restrict_mem measurableSet_Ioi).mono fun x hx => ?_)
  rw [norm_schlafli_line]
  exact exp_line_le hr hν (le_of_lt hx)

end MathlibExt.BesselAiry
