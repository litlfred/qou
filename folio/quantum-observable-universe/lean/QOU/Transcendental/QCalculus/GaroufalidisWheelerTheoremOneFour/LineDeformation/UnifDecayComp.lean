/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.StateLine.StateLineDifferentiableAt

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `UnifDecay.comp`

The state integral does not change when its line is moved through admissible lines.

Archimedean step: T3 `UnifDecay.comp`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

variable {ι : Type*} [Fintype ι]

theorem UnifDecay.comp {P Q : Type*} [TopologicalSpace P] [TopologicalSpace Q] {c d z T : P → ℂ} {A B : P → ι → ℂ} {φ : Q → P} {v : Q}
    (h : UnifDecay c d z A B T (φ v)) (hφ : ContinuousAt φ v) :
    UnifDecay (c ∘ φ) (d ∘ φ) (z ∘ φ) (A ∘ φ) (B ∘ φ) (T ∘ φ) v := by
  obtain ⟨δ, hδ, C, hC⟩ := h
  exact ⟨δ, hδ, C, hφ.eventually hC⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
