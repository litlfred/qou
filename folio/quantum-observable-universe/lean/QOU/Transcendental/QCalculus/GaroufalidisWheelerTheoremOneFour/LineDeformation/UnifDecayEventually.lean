/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineDeformation.UnifDecayComp

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `UnifDecay.eventually`

The state integral does not change when its line is moved through admissible lines.

Archimedean step: T3 `UnifDecay.eventually`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

variable {ι : Type*} [Fintype ι]

theorem UnifDecay.eventually {P : Type*} [TopologicalSpace P] {c d z T : P → ℂ} {A B : P → ι → ℂ} {v : P}
    (h : UnifDecay c d z A B T v) : ∀ᶠ v in 𝓝 v, UnifDecay c d z A B T v := by
  obtain ⟨δ, hδ, C, hC⟩ := h
  exact hC.eventually_nhds.mono fun u hu => ⟨δ, hδ, C, hu⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
