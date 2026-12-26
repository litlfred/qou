/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleRemoval.ArrN

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ExtendsAt.mul`

The product that removes the first poles in `z`.

Archimedean step: T3 `ExtendsAt.mul`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem ExtendsAt.mul {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E] {S F : E → ℂ} {Bad : Set E} {y : E} (h : ExtendsAt S Bad y) (hF : MultiAnalytic F y) :
    ExtendsAt (fun p => S p * F p) Bad y := by
  obtain ⟨G, h1, h2⟩ := h
  exact ⟨_, h1.mul hF, h2.mono fun p hp hb => by simp only [hp hb]⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
