/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SimplePoles.SimplePoleShift

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `SimplePole.mul`

Simple poles and their residues.

Archimedean step: T3 `SimplePole.mul`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem SimplePole.mul {f G : ℂ → ℂ} {a r : ℂ} (h : SimplePole f a r) (hG : AnalyticAt ℂ G a) : SimplePole (fun y => G y * f y) a (G a * r) := by
  obtain ⟨U, hU, rfl, hu⟩ := h
  refine ⟨fun y => G y * U y, hG.mul hU, rfl, hu.mono fun y hy => by simp only [hy, mul_div_assoc]⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
