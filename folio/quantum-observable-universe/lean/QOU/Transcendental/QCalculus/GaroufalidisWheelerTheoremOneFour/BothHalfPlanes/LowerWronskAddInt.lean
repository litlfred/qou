/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.PrefactorCongrPrime

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerWronsk_add_int`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `lowerWronsk_add_int`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash cutPlane entries_det jfac_mul actT_mul latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant kappaU img IsModularOffResonant BothLoci)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta)

open scoped MatrixGroups

variable {n : ℕ}

theorem lowerWronsk_add_int (z : ℂ) (p : Param n) (τ : ℂ) (k : ℤ) : lowerWronsk z p (τ + k) = lowerWronsk z p τ := by
  have h1 : e (τ + k) = e τ := by rw [e_add, e_int, mul_one]
  have h2 : b (τ + k) p = b τ p := by unfold b; rw [h1]
  have h3 : e (-(τ + k)) = e (-τ) := by rw [e_neg, e_neg, h1]
  have h4 : a (inverseParam (τ + k) p) = a (inverseParam τ p) := funext fun i => by rw [a_inverseParam, a_inverseParam, h1]
  have h5 : b (-(τ + k)) (inverseParam (τ + k) p) = b (-τ) (inverseParam τ p) := funext fun i => by rw [b_inverseParam, b_inverseParam, h1, h2]
  unfold lowerWronsk; rw [h2, h3, h4, h5]; simp only [prefactor_congr' h3 h4 h5]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
