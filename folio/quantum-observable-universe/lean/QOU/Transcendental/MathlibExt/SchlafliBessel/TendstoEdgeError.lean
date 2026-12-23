/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.AestronglyMeasurableEdgeErrorIntegrand
import QOU.Transcendental.MathlibExt.SchlafliBessel.EdgeErrorIntegrandLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegrableOnCubicWeight
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormEdgeKernelLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.TendstoEdgeKernel

/-!
# `tendsto_edgeError`

Part of the proof of Johansson's Lemma 3.9: the Airy limit at the edge. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `tendsto_edgeError`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem tendsto_edgeError (M : ℝ) : Tendsto (edgeError M) (𝓝[>] 0) (𝓝 0) := by
  have h := tendsto_integral_filter_of_dominated_convergence (l := 𝓝[>] (0 : ℝ))
    (μ := volume.restrict (Ioi (0 : ℝ)))
    (F := fun h v => ‖edgeKernel h v - Real.exp (-(v ^ 3 / 3))‖ * Real.exp (M * v / 2))
    (f := fun _ => (0 : ℝ)) (fun v => 2 * cubicWeight M v)
    (Eventually.of_forall fun h => aestronglyMeasurable_edgeError_integrand M h _)
    (by
      filter_upwards [self_mem_nhdsWithin] with h hh
      refine (ae_restrict_mem measurableSet_Ioi).mono fun v hv => ?_
      rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
      exact edgeError_integrand_le hh hv)
    ((integrableOn_cubicWeight M).const_mul 2)
    ((ae_restrict_mem measurableSet_Ioi).mono fun v hv => by
      have h := ((tendsto_edgeKernel hv).sub_const (Real.exp (-(v ^ 3 / 3)) : ℂ)).norm.mul_const
        (Real.exp (M * v / 2))
      simpa using h)
  rw [integral_zero] at h
  exact h

end MathlibExt.BesselAiry
