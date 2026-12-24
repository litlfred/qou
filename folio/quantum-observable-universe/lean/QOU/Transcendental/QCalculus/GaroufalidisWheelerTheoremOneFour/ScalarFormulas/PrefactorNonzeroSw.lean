/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarFormulas.PrefactorInt

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `PrefactorNonzero.sw`

The two scalar functions whose shifts give the cocycle of `S` and its inverse.

Archimedean step: T3 `PrefactorNonzero.sw`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

/-- the scalar function whose shifts give the inverse of the cocycle of `S` -/
noncomputable def invScalar (z : ℂ) (p : Param n) (τ : ℂ) : ℂ := nodeWeight (b (-1 / τ) (τ⁻¹ • p)) 0 / poleResidue z (shiftA p) (shiftB τ p) τ 0 * stateIntegral (integralPoint z p τ)

/-- the scalar function whose shifts give the cocycle of `S` -/
noncomputable def cocycleScalar (z : ℂ) (p : Param n) (τ : ℂ) : ℂ :=
  nodeWeight (b τ p) 0 / poleResidue (dualArg τ p z) (shiftA (dualParam τ p)) (shiftB τ (dualParam τ p)) τ 0 * stateIntegral (integralPoint (dualArg τ p z) (dualParam τ p) τ)

/-- no prefactor vanishes -/
def PrefactorNonzero (z : ℂ) (p : Param n) (τ : ℂ) : Prop := ∀ j, prefactor j z p τ ≠ 0

theorem PrefactorNonzero.sw {z τ : ℂ} {p : Param n} (h : 0 < τ.im) (hr : RegularStrip z p τ) (hE : PrefactorNonzero z p τ) : PrefactorNonzero (z / τ) (τ⁻¹ • p) (-1 / τ) := fun j h0 => by
  have g2 := GenericParam_of (dual_im h) (hr.nr.sw (im_swapPeriods h))
  have h1 := pre_one h hr.nr hr.zl j
  rw [h0, mul_zero] at h1
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero (diagWeight_ne (im_swapPeriods h) j) (hE j)) (nodeWeight_ne g2 j)) (poleResidue_ne h hr.nr 0) h1

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
