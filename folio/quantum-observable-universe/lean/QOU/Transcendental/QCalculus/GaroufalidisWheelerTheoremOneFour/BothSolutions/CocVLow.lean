/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothSolutions.CocVUp

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `cocV_low`

One function extends the cocycles of `U` and `V` on both half planes, each on its own domain.

Archimedean step: T3 `cocV_low`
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

/-- the cocycle of `V`, for `|q| > 1`, where no prefactor vanishes -/
theorem cocV_low (γ : SL(2, ℤ)) {z τ : ℂ} {p : Param n} (h : τ.im < 0) (hr : RegularPoint z p τ) (hE : PrefactorRegular z p τ) (integrand : ∀ l, ¬ InLattice (z + p.1 l) τ)
    (hV : ∀ i : Fin (n + 1), ‖(e (z + (i : ℕ) * τ))⁻¹‖ < 1) (hV' : ∀ i : Fin (n + 1), ‖(e (z / jfac γ τ + (i : ℕ) * actT γ τ))⁻¹‖ < 1) :
    lowerCocycle γ z p τ = ofEntries (VLow (z / jfac γ τ) ((jfac γ τ)⁻¹ • p) (actT γ τ)) * Ring.inverse (ofEntries (VLow z p τ)) := by
  have hj := jfac_ne_low γ h
  refine (cocycle_transfer (UVM_low h hr hE integrand hV) (UVM_low (actT_im_low γ h) (hr.act γ hj) (hE.act γ hj) (fun l => not_lat_act γ hj (integrand l)) hV') (d' := fun j => jfac γ τ ^ (-kappaU j))
    (ext_entry fun l j => ?_) (fun i => by rw [← zpow_add₀ hj, neg_add_cancel, zpow_zero]) (lowerWronsk_unit h hr.rp hE)).2
  rw [entry_mul_scale, entry_ofEntries, entry_ofEntries, lowerMonodromy_modular_low γ z p h, mul_comm]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
