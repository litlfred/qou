/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Assembly.ThZeroIffShift
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `th_lat`

The modularity clause, for every matrix in `SL(2, ℤ)`.

Archimedean step: T3 `th_lat`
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

theorem th_lat {τ x : ℂ} (h : 0 < τ.im) (hx : InLattice x τ) : th x τ = 0 := by
  obtain ⟨m, k, rfl⟩ := hx
  induction k using Int.induction_on with
  | zero =>
    unfold th
    rw [Int.cast_zero, zero_mul, add_zero, e_int]; exact jacobiTheta_one _
  | succ k ih =>
    rw [← th_zero_iff_shift h]; convert ih using 2; push_cast; ring
  | pred k ih =>
    rw [← th_zero_iff_shift h] at ih; convert ih using 2; push_cast; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
