/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormEdgeKernelLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.RayLenPos
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh

/-!
# `scaled_ray_integral`

Part of the proof of Johansson's Lemma 3.9: the Airy limit at the edge. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `scaled_ray_integral`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem scaled_ray_integral {h : ℝ} (hh : 0 < h) (ξ : ℝ) :
    (h⁻¹ : ℝ) • ∫ u in (0 : ℝ)..rayLen,
        schlafli (2 / h ^ 3) (2 / h ^ 3 + ξ / h) ((0 : ℝ) + u * rayDir) * rayDir =
      ∫ v in Ioi (0 : ℝ), edgeKernel h v * cexp (-(ξ * v * rayDir)) * rayDir := by
  have h1 := integral_comp_mul_left_Ioi ((Iic rayLen).indicator fun u : ℝ =>
    schlafli (2 / h ^ 3) (2 / h ^ 3 + ξ / h) ((0 : ℝ) + u * rayDir) * rayDir) 0 hh
  rw [mul_zero, setIntegral_indicator measurableSet_Iic, Ioi_inter_Iic,
    ← intervalIntegral.integral_of_le rayLen_pos.le] at h1
  rw [← h1]
  refine integral_congr_ae (Eventually.of_forall fun v => ?_)
  simp only [edgeKernel, indicator_apply]
  split_ifs
  · rw [schlafli, schlafli, ← Complex.exp_add]
    congr 2
    have hc : (h : ℂ) ≠ 0 := by exact_mod_cast hh.ne'
    push_cast
    field_simp
    ring
  · rw [zero_mul, zero_mul]

end MathlibExt.BesselAiry
