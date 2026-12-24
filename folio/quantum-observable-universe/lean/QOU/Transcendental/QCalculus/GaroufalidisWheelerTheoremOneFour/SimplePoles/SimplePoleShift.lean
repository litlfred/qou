/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SimplePoles.PuncturedSub

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `SimplePole.shift`

Simple poles and their residues.

Archimedean step: T3 `SimplePole.shift`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem SimplePole.shift {f : ℂ → ℂ} {a b r : ℂ} (h : SimplePole f (a + b) r) : SimplePole (fun y => f (y + b)) a r := by
  obtain ⟨U, hU, rfl, hu⟩ := h
  refine ⟨fun y => U (y + b), hU.comp_of_eq (analyticAt_id.add analyticAt_const) rfl, rfl, ?_⟩
  have := punctured_sub a b 1 one_ne_zero
  simp only [one_mul] at this
  rw [add_comm b a] at this
  filter_upwards [this.eventually hu] with y hy
  rw [add_comm b y] at hy; rw [hy]; congr 1; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
