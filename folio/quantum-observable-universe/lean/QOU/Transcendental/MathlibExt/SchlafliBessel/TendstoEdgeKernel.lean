/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormEdgeKernelLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormRayDir
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormSinhSubLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.RayDirCube
import QOU.Transcendental.MathlibExt.SchlafliBessel.RayLenPos
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh

/-!
# `tendsto_edgeKernel`

Part of the proof of Johansson's Lemma 3.9: the Airy limit at the edge. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `tendsto_edgeKernel`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem tendsto_edgeKernel {v : ℝ} (hv : 0 < v) :
    Tendsto (fun h => edgeKernel h v) (𝓝[>] 0) (𝓝 (Real.exp (-(v ^ 3 / 3)) : ℂ)) := by
  have hexp : Tendsto (fun h : ℝ => ((2 / h ^ 3 : ℝ) : ℂ) *
      (Complex.sinh ((h * v : ℝ) * rayDir) - (h * v : ℝ) * rayDir)) (𝓝[>] 0)
      (𝓝 (-(v ^ 3 / 3) : ℝ)) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    have h0 : Tendsto (fun h : ℝ => 2 * v ^ 4 * h) (𝓝[>] 0) (𝓝 0) := by
      have : Tendsto (fun h : ℝ => 2 * v ^ 4 * h) (𝓝 0) (𝓝 (2 * v ^ 4 * 0)) :=
        tendsto_id.const_mul _
      rw [mul_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ h0
    have h1 : ∀ᶠ h : ℝ in 𝓝[>] 0, h < 1 / v :=
      (gt_mem_nhds (by positivity)).filter_mono nhdsWithin_le_nhds
    filter_upwards [h1, self_mem_nhdsWithin] with h h1 hh
    have hh0 : (0 : ℝ) < h := hh
    have hz : ‖((h * v : ℝ) : ℂ) * rayDir‖ = h * v := by
      rw [norm_mul, norm_rayDir, mul_one, Complex.norm_real, Real.norm_eq_abs,
        abs_of_pos (by positivity)]
    have hb := norm_sinh_sub_le (z := ((h * v : ℝ) : ℂ) * rayDir) (by
      rw [hz]; rw [lt_div_iff₀ hv] at h1; exact h1.le)
    have e : ((2 / h ^ 3 : ℝ) : ℂ) * (Complex.sinh ((h * v : ℝ) * rayDir) - (h * v : ℝ) * rayDir) -
        ((-(v ^ 3 / 3) : ℝ) : ℂ) = ((2 / h ^ 3 : ℝ) : ℂ) *
          (Complex.sinh ((h * v : ℝ) * rayDir) - (h * v : ℝ) * rayDir -
            ((h * v : ℝ) * rayDir) ^ 3 / 6) := by
      have hc : (h : ℂ) ≠ 0 := by exact_mod_cast hh0.ne'
      rw [mul_pow _ rayDir, rayDir_cube]
      push_cast
      field_simp
      ring
    rw [e, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
    calc _ ≤ 2 / h ^ 3 * (h * v) ^ 4 := by
          rw [hz] at hb; exact mul_le_mul_of_nonneg_left hb (by positivity)
      _ = _ := by field_simp
  have h2 := (Complex.continuous_exp.tendsto _).comp hexp
  rw [← Complex.ofReal_exp] at h2
  refine h2.congr' ?_
  have h1 : ∀ᶠ h : ℝ in 𝓝[>] 0, h < rayLen / v :=
    (gt_mem_nhds (div_pos rayLen_pos hv)).filter_mono nhdsWithin_le_nhds
  filter_upwards [h1] with h h1
  rw [edgeKernel, indicator_of_mem (by rw [lt_div_iff₀ hv] at h1; exact h1.le), schlafli]
  simp only [Function.comp, Complex.ofReal_zero, zero_add]
  congr 1
  ring

end MathlibExt.BesselAiry
