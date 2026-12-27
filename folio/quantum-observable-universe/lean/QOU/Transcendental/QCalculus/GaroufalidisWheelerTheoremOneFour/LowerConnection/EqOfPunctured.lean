/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConnectionGeneric.RowLowGeneric
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `eq_of_punctured`

The connection formula for `|q| > 1`, wherever the solutions at `t = ∞` are given by their series, by continuity.

Archimedean step: T3 `eq_of_punctured`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant phi qPochFin)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

variable {n : ℕ} {σ : ℂ}

/-- two continuous functions that agree near a point agree at the point -/
theorem eq_of_punctured {f g : ℂ → ℂ} {z : ℂ} (hf : ContinuousAt f z) (hg : ContinuousAt g z) (he : ∀ᶠ y in 𝓝[≠] z, f y = g y) : f z = g z :=
  tendsto_nhds_unique_of_eventuallyEq (hf.tendsto.mono_left (nhdsWithin_le_nhds (s := {z}ᶜ))) (hg.tendsto.mono_left nhdsWithin_le_nhds) he

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
