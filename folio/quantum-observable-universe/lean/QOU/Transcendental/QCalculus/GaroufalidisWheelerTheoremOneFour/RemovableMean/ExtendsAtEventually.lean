/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovableMean.CircleMeanAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ExtendsAt.eventually`

Removal of singularities by the mean over a circle.

Archimedean step: T3 `ExtendsAt.eventually`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- `S` extends analytically at `x` from the complement of `Bad` -/
def ExtendsAt (S : E → ℂ) (Bad : Set E) (x : E) : Prop := ∃ G, MultiAnalytic G x ∧ ∀ᶠ p in 𝓝 x, p ∉ Bad → S p = G p

theorem ExtendsAt.eventually {S : E → ℂ} {Bad : Set E} {x : E} (h : ExtendsAt S Bad x) : ∀ᶠ y in 𝓝 x, ExtendsAt S Bad y := by
  obtain ⟨G, h1, h2⟩ := h
  filter_upwards [h1.eventually, h2.eventually_nhds] with y h3 h4 using ⟨G, h3, h4⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
