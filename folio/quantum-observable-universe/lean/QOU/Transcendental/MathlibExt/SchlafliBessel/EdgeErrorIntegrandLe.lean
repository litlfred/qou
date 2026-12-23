/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegrableOnCubicWeight
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormEdgeKernelLe

/-!
# `edgeError_integrand_le`

Part of the proof of Johansson's Lemma 3.9: the Airy limit at the edge. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `edgeError_integrand_le`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

/-- The error of the Airy approximation, uniform in `|ξ| ≤ M`. -/
noncomputable def edgeError (M h : ℝ) : ℝ :=
  ∫ v in Ioi (0 : ℝ), ‖edgeKernel h v - Real.exp (-(v ^ 3 / 3))‖ * Real.exp (M * v / 2)

theorem edgeError_integrand_le {M h v : ℝ} (hh : 0 < h) (hv : 0 < v) :
    ‖edgeKernel h v - Real.exp (-(v ^ 3 / 3))‖ * Real.exp (M * v / 2) ≤ 2 * cubicWeight M v := by
  have h1 := norm_edgeKernel_le hh hv.le
  have h2 : ‖((Real.exp (-(v ^ 3 / 3)) : ℝ) : ℂ)‖ ≤ Real.exp (-(v ^ 3 / 40)) := by
    rw [Complex.norm_real, Real.norm_eq_abs, Real.abs_exp, Real.exp_le_exp]
    have : 0 ≤ v ^ 3 := by positivity
    linarith
  have h3 : cubicWeight M v = Real.exp (-(v ^ 3 / 40)) * Real.exp (M * v / 2) := by
    rw [cubicWeight, ← Real.exp_add]; congr 1; ring
  rw [h3, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right ((norm_sub_le _ _).trans (by linarith)) (Real.exp_pos _).le

end MathlibExt.BesselAiry
