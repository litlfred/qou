/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDuality.WronskContCongr

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `inverseRat_transp`

The self-duality of the equation (Proposition 3.1), and the exchange of the periods.

Archimedean step: T3 `inverseRat_transp`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

/-- the solution at `q⁻¹` -/
noncomputable def inverseWronsk (z : ℂ) (p : Param n) (τ : ℂ) : Module.End ℂ (Fin (n + 1) → ℂ) := wronskCont z (inverseParam τ p) (-τ)

/-- the matrix of rational functions at `q⁻¹` -/
noncomputable def inverseRat (z : ℂ) (p : Param n) (τ : ℂ) : Module.End ℂ (Fin (n + 1) → ℂ) := ratMatrix z (inverseParam τ p) (-τ)

theorem inverseRat_transp {z τ : ℂ} (h : τ.im < 0) {p : Param n} (hr : RegularStrip z p τ) : 
    transp (prodMatrix (a (inverseParam τ p)) (b (-τ) (inverseParam τ p)) (e (-τ)) (e z)) = prodMatrix (a p) (b τ p) (e τ) (e z) := by
  have hi : 0 < (-τ).im := by rw [neg_im]; linarith
  have h0 := e_ne_zero τ
  refine ext_entry fun i l => ?_
  have h1 := prodMatrix_dual (GenericParam_of hi hr.pd.nr) hr.pd.tz i l
  rw [entry_transp, ← h1, e_neg, inv_inv]
  congr 2
  · funext i; rw [a_inverseParam, mul_inv_cancel_left₀ h0]
  · funext i; rw [b_inverseParam]; field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
