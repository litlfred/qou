/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleRelation.WronskCocycleInvShift

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `inv_cocycleS`

The cocycle relation, and the cocycles of the translations.

Archimedean step: T3 `inv_cocycleS`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash entries_det jfac_mul actT_mul)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant kappaU Bconst)

open scoped MatrixGroups

variable {n : ℕ}

theorem inv_cocycleS {z τ : ℂ} {p : Param n} (h : 0 < τ.im) (hr : RegularStrip z p τ) (hE : PrefactorNonzero z p τ) : cocycleSInv z p τ = Ring.inverse (cocycleS z p τ) := by
  have h0 := im_swapPeriods h
  have u1 := wronskCont_det h hr hE
  have u2 := wronskCont_det (dual_im h) (hr.sw h0) (hE.sw h hr)
  refine (inverse_eq_of_mul_eq_one ?_).symm
  rw [cocycleS, cocycleSInv, ← mul_assoc, ← mul_assoc, Ring.inverse_mul_cancel_right _ _ u1, mul_assoc _ (scale _) (scale _), scale_mul,
    show (fun i => (diagWeight τ i)⁻¹ * diagWeight τ i) = fun _ => 1 from funext fun i => inv_mul_cancel₀ (diagWeight_ne h0 i), scale_one, mul_one,
    Ring.mul_inverse_cancel _ u2]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
