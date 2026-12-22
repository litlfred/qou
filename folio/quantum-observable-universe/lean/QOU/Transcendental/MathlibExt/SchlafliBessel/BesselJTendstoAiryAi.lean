/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.AbsScaledBesselJSubLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.EdgeErrorIntegrandLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.TendstoEdgeError

/-!
# `besselJ_tendsto_airyAi`

Part of the proof of Johansson's Lemma 3.9: the Airy limit at the edge. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `besselJ_tendsto_airyAi`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

/-- **The Airy limit at the edge**, uniform on bounded intervals. -/
theorem besselJ_tendsto_airyAi (M : ℝ) :
    TendstoUniformlyOn (fun h ξ => h⁻¹ * besselJ (2 / h ^ 3 + ξ / h) (2 / h ^ 3)) airyAi
      (𝓝[>] 0) (Icc (-M) M) := by
  rw [Metric.tendstoUniformlyOn_iff]
  intro ε hε
  have h1 : Tendsto (fun h : ℝ => edgeError M h + h ^ 2) (𝓝[>] 0) (𝓝 0) := by
    have h2 : Tendsto (fun h : ℝ => h ^ 2) (𝓝 0) (𝓝 (0 ^ 2)) := (continuous_pow 2).tendsto 0
    simpa using (tendsto_edgeError M).add (h2.mono_left nhdsWithin_le_nhds)
  have h2 : ∀ᶠ h : ℝ in 𝓝[>] 0, h ^ 2 * |M| < 2 := by
    have : Tendsto (fun h : ℝ => h ^ 2 * |M|) (𝓝 0) (𝓝 (0 ^ 2 * |M|)) :=
      ((continuous_pow 2).mul continuous_const).tendsto 0
    exact (this.eventually (gt_mem_nhds (by simp))).filter_mono nhdsWithin_le_nhds
  filter_upwards [h1.eventually (gt_mem_nhds hε), h2, self_mem_nhdsWithin] with h h3 h4 hh ξ hξ
  have hh0 : (0 : ℝ) < h := hh
  rw [dist_comm, Real.dist_eq]
  refine (abs_scaled_besselJ_sub_le hh0 ?_ hξ.1).trans_lt h3
  have e : 2 / h ^ 3 + ξ / h = (2 + h ^ 2 * ξ) / h ^ 3 := by field_simp
  rw [e]
  refine div_nonneg ?_ (by positivity)
  have h5 : -|M| ≤ ξ := (neg_le_neg (le_abs_self M)).trans hξ.1
  nlinarith [mul_le_mul_of_nonneg_left h5 (sq_nonneg h)]

end MathlibExt.BesselAiry
