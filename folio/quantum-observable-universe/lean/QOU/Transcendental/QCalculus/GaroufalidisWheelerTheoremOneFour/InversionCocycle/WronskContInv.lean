/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.InversionCocycle.RegularStripTz

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `wronskCont_inv`

The cocycle of `S` and its inverse as matrices of shifts of the scalar functions.

Archimedean step: T3 `wronskCont_inv`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

/-- the matrix of rational functions attached to a point -/
noncomputable def ratMatrix (z : ℂ) (p : Param n) (τ : ℂ) : Module.End ℂ (Fin (n + 1) → ℂ) := prodMatrix (a p) (b τ p) (e τ) (e z)

theorem wronskCont_inv {z τ : ℂ} {p : Param n} (h : 0 < τ.im) (hr : RegularStrip z p τ) (hE : PrefactorNonzero z p τ) :
    wronskCont z p τ * (scale (fun j => (prefactor j z p τ)⁻¹) * dualWronsk (a p) (b τ p) (e τ) (e z) * Ring.inverse (ratMatrix z p τ)) = 1 := by
  have hg := GenericParam_of h hr.nr
  rw [wronskCont, mul_assoc, ← mul_assoc (scale _), ← mul_assoc (scale _), scale_mul,
    show (fun i => prefactor i z p τ * (prefactor i z p τ)⁻¹) = fun _ => 1 from funext fun i => mul_inv_cancel₀ (hE i), scale_one, one_mul,
    ← mul_assoc, (normWronsk_mul_dualWronsk hg hr.tz).1]
  exact Ring.mul_inverse_cancel _ (normWronsk_mul_dualWronsk hg hr.tz).2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
