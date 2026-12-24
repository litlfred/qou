/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarFunction.StateIntegralOfIm

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `nonreal_neBot`

The state integral as an analytic function of all parameters, for `τ` off the negative real axis.

Archimedean step: T3 `nonreal_neBot`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem nonreal_neBot (τ : ℂ) : (𝓝[{τ | τ.im = 0}ᶜ] τ).NeBot := by
  have h1 : Tendsto (fun s : ℝ => τ + s * I) (𝓝[>] 0) (𝓝[{τ | τ.im = 0}ᶜ] τ) := by
    have h0 : ContinuousAt (fun s : ℝ => τ + s * I) 0 := by fun_prop
    have h1 := h0.tendsto
    simp only [ofReal_zero, zero_mul, add_zero] at h1
    refine tendsto_nhdsWithin_iff.2 ⟨h1.mono_left nhdsWithin_le_nhds, ?_⟩
    by_cases h : τ.im = 0
    · filter_upwards [self_mem_nhdsWithin] with s hs
      simp [h]; exact (show 0 < s from hs).ne'
    · refine Filter.Eventually.filter_mono nhdsWithin_le_nhds ?_
      have h3 : ContinuousAt (fun s : ℝ => (τ + s * I).im) 0 := by fun_prop
      exact h3.eventually_ne (by simpa using h)
  exact h1.neBot

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
