/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.InductionStep.ContNat
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricModular
import QOU.Transcendental.MathlibExt.OsgoodLemma
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `th_zero_iff_shift`

The modularity clause, for every matrix in `SL(2, ℤ)`.

Archimedean step: T3 `th_zero_iff_shift`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash entries_det jfac_mul actT_mul cutPlane latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric

open scoped MatrixGroups

open MathlibExt.QPochhammerTheta

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

variable {n : ℕ}

theorem th_zero_iff_shift {τ : ℂ} (h : 0 < τ.im) (x : ℂ) : th (x - τ) τ = 0 ↔ th x τ = 0 := by
  rw [th_sub_tau h]; simp [e_ne_zero]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
