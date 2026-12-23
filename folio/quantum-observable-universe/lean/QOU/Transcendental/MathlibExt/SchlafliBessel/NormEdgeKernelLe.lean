/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormSchlafliRayLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.RayLenPos
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh
import Mathlib.Analysis.SumOverResidueClass
import Mathlib.Topology.UniformSpace.UniformConvergence
import QOU.Transcendental.MathlibExt.BesselAiryReal.AiryAiZero

/-!
# `norm_edgeKernel_le`

Part of the proof of Johansson's Lemma 3.9: the Airy limit at the edge. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `norm_edgeKernel_le`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

/-- The part of the integrand on the ray that does not depend on `ξ`. -/
noncomputable def edgeKernel (h v : ℝ) : ℂ :=
  (Iic rayLen).indicator (fun u : ℝ => schlafli (2 / h ^ 3) (2 / h ^ 3) ((0 : ℝ) + u * rayDir)) (h * v)

theorem norm_edgeKernel_le {h v : ℝ} (hh : 0 < h) (hv : 0 ≤ v) :
    ‖edgeKernel h v‖ ≤ Real.exp (-(v ^ 3 / 40)) := by
  rw [edgeKernel, indicator_apply]
  split_ifs with hu
  · refine (norm_schlafli_ray_le (by positivity) le_rfl (by positivity) hu).trans ?_
    rw [← Real.exp_add, Real.exp_le_exp, Real.cosh_zero, Real.sinh_zero]
    refine le_of_eq ?_
    field_simp
    ring
  · rw [norm_zero]; exact (Real.exp_pos _).le

end MathlibExt.BesselAiry
