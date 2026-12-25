/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerSeries.PhiLow

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `pre_low`

The solutions for `|q| > 1` are the dual series at `q⁻¹`.

Archimedean step: T3 `pre_low`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant phi)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

/-- the prefactors at `q` and at `q⁻¹` -/
theorem pre_low {z τ : ℂ} (h : τ.im < 0) {p : Param n} (hr : RegularStrip z p τ) (hE : PrefactorRegular z p τ) (j : Fin (n + 1)) :
    BconstLow j p τ * thetaLow ((e τ)⁻¹ * b τ p j * e z) (e τ) / thetaLow (e z) (e τ) =
      dualitySign ℂ j / (nodeWeight (b τ p) 0 * prefactor j z (inverseParam τ p) (-τ)) * nodeWeight (b τ p) j := by
  have hi : 0 < (-τ).im := by rw [neg_im]; linarith
  have hr' := hr.pd
  have hE' := hE.pd.en hi hr' j
  have h0 := e_ne_zero τ
  have h1 := Bconst_mul h hr.nr hr'.nr j
  have hk0 := nodeWeight_ne (GenericParam_of hi hr'.nr) (0 : Fin (n + 1))
  rw [show nodeWeight (b (-τ) (inverseParam τ p)) 0 = nodeWeight (b τ p) 0 from nodeWeight_inverseParam τ p 0] at hk0
  have hb := b_ne τ p j
  have hz := e_ne_zero z
  have hx : (e τ)⁻¹ * b τ p j ≠ 0 := mul_ne_zero (inv_ne_zero h0) hb
  have e1 : prefactor j z (inverseParam τ p) (-τ) = Bconst j (inverseParam τ p) (-τ) * jacobiTheta ((e τ)⁻¹ * b τ p j * e z) (e τ)⁻¹ / jacobiTheta (e z) (e τ)⁻¹ := by
    unfold prefactor; rw [b_inverseParam, e_neg, show (e τ)⁻¹⁻¹ * ((e τ ^ 2)⁻¹ * b τ p j) = (e τ)⁻¹ * b τ p j by field_simp]
  rw [e1] at hE'
  have n1 : jacobiTheta (e z) (e τ)⁻¹ ≠ 0 := fun h2 => hE' (by rw [h2, div_zero])
  have n2 : jacobiTheta ((e τ)⁻¹ * b τ p j * e z) (e τ)⁻¹ ≠ 0 := fun h2 => hE' (by rw [h2, mul_zero, zero_div])
  have n3 : Bconst j (inverseParam τ p) (-τ) ≠ 0 := fun h2 => hE' (by rw [h2, zero_mul, zero_div])
  have h1' : BconstLow j p τ = dualitySign ℂ j * ((e τ)⁻¹ * b τ p j) * (nodeWeight (b τ p) j / nodeWeight (b τ p) 0) / Bconst j (inverseParam τ p) (-τ) := (eq_div_iff n3).2 h1
  rw [e1, h1', thetaLow, thetaLow, jacobiTheta_inv (mul_ne_zero hx hz), jacobiTheta_inv hz]
  generalize (e τ)⁻¹ * b τ p j = x at *
  field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
