/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothSolutions.UnitOfDet

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `cocV_up`

One function extends the cocycles of `U` and `V` on both half planes, each on its own domain.

Archimedean step: T3 `cocV_up`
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

/-- the cocycle of `V`, for `|q| < 1`, where no prefactor vanishes -/
theorem cocV_up (γ : SL(2, ℤ)) {z τ : ℂ} {p : Param n} (h : 0 < τ.im) (hr : RegularPoint z p τ) (hE : PrefactorRegular z p τ) (integrand : ∀ l, ¬ InLattice (z + p.1 l) τ)
    (hV : ∀ i : Fin (n + 1), ‖e τ * (∏ k : Fin n, e (p.2 k)) / ((∏ k, a p k) * e (z + (i : ℕ) * τ))‖ < 1)
    (hV' : ∀ i : Fin (n + 1), ‖e (actT γ τ) * (∏ k : Fin n, e (((jfac γ τ)⁻¹ • p).2 k)) / ((∏ k, a ((jfac γ τ)⁻¹ • p) k) * e (z / jfac γ τ + (i : ℕ) * actT γ τ))‖ < 1) :
    wronskCocycle γ z p τ = ofEntries (QOU.QCalculus.GaroufalidisWheelerHypergeometric.V (z / jfac γ τ) ((jfac γ τ)⁻¹ • p) (actT γ τ)) *
      Ring.inverse (ofEntries (QOU.QCalculus.GaroufalidisWheelerHypergeometric.V z p τ)) := by
  have hj := jfac_ne γ h
  refine (cocycle_transfer (UVM_up h hr integrand hV) (UVM_up (actT_im γ h) (hr.act γ hj) (fun l => not_lat_act γ hj (integrand l)) hV') (d' := fun j => jfac γ τ ^ kappaU j) (ext_entry fun l j => ?_)
    (fun i => by rw [← zpow_add₀ hj, add_neg_cancel, zpow_zero]) (wronskCont_det h hr.rp (hE.en h hr.rp))).2
  have h1 := (monodromyLawAt_iff _ _ _ _ _ _ _).1 (Mexp_modular γ z p h) l j
  rw [entry_mul_scale]
  refine (entry_ofEntries _ l j).trans (Eq.trans ?_ (congrArg (· * _) (entry_ofEntries _ l j).symm))
  rw [← h1, kappaV, zpow_zero, one_mul, mul_assoc, ← zpow_add₀ hj, neg_add_cancel, zpow_zero, mul_one]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
