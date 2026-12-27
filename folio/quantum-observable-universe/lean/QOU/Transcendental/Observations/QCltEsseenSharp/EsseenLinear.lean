/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.Observations.QCltEsseenSharp.AbsSmoothLeIntegral
import QOU.Transcendental.Observations.QCltEsseenSharp.Esseen

/-!
# Esseen's inequality with a linear majorant

Archimedean step: T3 `esseen_linear`

If the characteristic function of `ν` differs from `e^{−t²/2}` by at most `C |t|` for `|t| ≤ T`, the
distribution function differs from the normal one by at most `2CT/π + 24/(π√(2π) T)`. With `C` of
order `n^{−1/2}` the choice `T = n^{1/4}` gives a rate `n^{−1/4}`.
-/

set_option autoImplicit false

namespace QOU.Observations.QCltEsseenSharp

open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSmoothing QOU.Observations.QCltEsseenSharpKernel

variable {T : ℝ} {ν : Measure ℝ}

/-- **Esseen's inequality with a linear majorant.** -/
theorem esseen_linear [IsProbabilityMeasure ν] (hν : Integrable id ν) (hT : 0 < T) {C : ℝ}
    (hC : 0 ≤ C) (hψ : ∀ t : ℝ, |t| ≤ T →
      ‖charFun ν t - (Real.exp (-t ^ 2 / 2) : ℂ)‖ ≤ C * |t|)
    (a : ℝ) : |ν.real (Iic a) - (gaussianReal 0 1).real (Iic a)|
      ≤ 2 * C * T / π + 24 * (√(2 * π))⁻¹ / (π * T) := by
  have hb : ∀ z, |Dlt ν z| ≤ 1 := fun z => by
    rw [Dlt, abs_le]
    constructor <;> linarith [measureReal_nonneg (μ := ν) (s := Iic z),
      measureReal_le_one (μ := ν) (s := Iic z),
      measureReal_nonneg (μ := gaussianReal 0 1) (s := Iic z),
      measureReal_le_one (μ := gaussianReal 0 1) (s := Iic z)]
  have hup : ∀ x s, 0 ≤ s → Dlt ν x - (√(2 * π))⁻¹ * s ≤ Dlt ν (x + s) := fun x s hs => by
    have h1 : ν.real (Iic x) ≤ ν.real (Iic (x + s)) :=
      measureReal_mono (Iic_subset_Iic.2 (by linarith))
    have h2 := Phi_sub_le_sharp (show x ≤ x + s by linarith)
    rw [add_sub_cancel_left] at h2
    simp only [Dlt]; linarith
  set G : ℝ → ℝ := (Icc (-T) T).indicator fun _ => C with hGdef
  have hG0 : ∀ t, 0 ≤ G t := indicator_nonneg fun _ _ => hC
  have hGi : Integrable G := (integrable_indicator_iff measurableSet_Icc).2
    (integrableOn_const (by simp))
  have hGv : ∫ t, G t = 2 * T * C := by
    rw [hGdef, integral_indicator_const C measurableSet_Icc,
        Real.volume_real_Icc_of_le (by linarith),
      smul_eq_mul]
    ring
  have hsm : ∀ x, |∫ y, Dlt ν (x - y) * kern T y| ≤ (2 * π)⁻¹ * ∫ t, G t := by
    refine abs_smooth_le_integral hT hν hG0 hGi fun t ht => ?_
    have ht' : t ∈ Icc (-T) T := abs_le.1 ht
    rw [hGdef, indicator_of_mem ht', ← abs_neg t]
    have := hψ (-t) (by rwa [abs_neg])
    rwa [neg_sq] at this
  have := abs_le_of_smooth hT measurable_Dlt hb (by positivity) hup hsm a
  refine this.trans (le_of_eq ?_)
  rw [hGv]
  field_simp

end QOU.Observations.QCltEsseenSharp
