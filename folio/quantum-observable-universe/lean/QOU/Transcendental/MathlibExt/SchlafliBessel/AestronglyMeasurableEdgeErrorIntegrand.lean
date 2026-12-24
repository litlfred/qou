/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.AestronglyMeasurableEdgeKernel
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormEdgeKernelLe

/-!
# `aestronglyMeasurable_edgeError_integrand`

Part of the proof of Johansson's Lemma 3.9: the Airy limit at the edge. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `aestronglyMeasurable_edgeError_integrand`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem aestronglyMeasurable_edgeError_integrand (M h : ℝ) (μ : Measure ℝ) :
    AEStronglyMeasurable (fun v : ℝ =>
      ‖edgeKernel h v - Real.exp (-(v ^ 3 / 3))‖ * Real.exp (M * v / 2)) μ :=
  ((aestronglyMeasurable_edgeKernel h μ).sub
    (by fun_prop : Continuous _).aestronglyMeasurable).norm.mul
      (by fun_prop : Continuous _).aestronglyMeasurable

end MathlibExt.BesselAiry
