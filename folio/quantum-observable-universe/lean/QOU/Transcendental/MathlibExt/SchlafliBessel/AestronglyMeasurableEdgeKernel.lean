/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormEdgeKernelLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh

/-!
# `aestronglyMeasurable_edgeKernel`

Part of the proof of Johansson's Lemma 3.9: the Airy limit at the edge. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `aestronglyMeasurable_edgeKernel`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem aestronglyMeasurable_edgeKernel (h : ℝ) (μ : Measure ℝ) :
    AEStronglyMeasurable (edgeKernel h) μ := by
  unfold edgeKernel
  exact (((by fun_prop : Continuous fun u : ℝ =>
    schlafli (2 / h ^ 3) (2 / h ^ 3) ((0 : ℝ) + u * rayDir)).measurable.indicator
      measurableSet_Iic).comp (measurable_const_mul h)).aestronglyMeasurable

end MathlibExt.BesselAiry
