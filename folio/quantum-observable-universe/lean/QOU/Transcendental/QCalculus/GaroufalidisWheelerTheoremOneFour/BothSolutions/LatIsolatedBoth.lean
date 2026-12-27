/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FundamentalSolutions.UVMUp
import MathlibExt.EndCocycleTransfer
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lat_isolated_both`

One function extends the cocycles of `U` and `V` on both half planes, each on its own domain.

Archimedean step: T3 `lat_isolated_both`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero cocycle cutPlane latticeTranslates jfac actT monodromyLawAt_iff)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b U gSol ULocus VLocus InLattice Resonant kappaU kappaV img Mexp Mexp_modular)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (numerator_ne_zero)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta)

open scoped MatrixGroups

variable {n : ℕ}

theorem lat_isolated_both {τ : ℂ} (h : τ.im ≠ 0) (c z : ℂ) : ∀ᶠ y in 𝓝[≠] z, ¬ InLattice (y + c) τ := by
  rcases lt_or_gt_of_ne h with h1 | h1
  · refine (lat_isolated (τ := -τ) (by rw [neg_im]; linarith) c z).mono fun y hy hl => hy (lat_neg hl)
  · exact lat_isolated h1 c z

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
