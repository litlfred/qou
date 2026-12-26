/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FaddeevFunction.AnalyticAtFaddeevPhi

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `eq_of_countable`

Faddeev's quantum dilogarithm in the variables `y`, `τ`, with quasi-periods `1` and `τ`.

Archimedean step: T3 `eq_of_countable`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

/-- Two functions continuous at `y` that agree off a countable set agree at `y`. -/
theorem eq_of_countable {f g : ℂ → ℂ} {y : ℂ} {S : Set ℂ} (hS : S.Countable) (hf : ContinuousAt f y) (hg : ContinuousAt g y)
    (h : ∀ y', y' ∉ S → True → f y' = g y') : f y = g y := by
  refine tendsto_nhds_unique_of_frequently_eq hf hg ?_
  have h1 : ∃ᶠ y' in 𝓝 y, y' ∈ Sᶜ := mem_closure_iff_frequently.1 (hS.dense_compl ℝ y)
  exact h1.mono fun y' hy' => h y' hy' trivial

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
