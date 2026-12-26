import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ThetaDiv

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 48 of 61: `gSol_eq`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 gSol_eq
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

variable {n : ℕ} (z : ℂ) (p : Param n)

/-- The solution `g` at `t = ∞` in terms of the residue constants and `seriesAtInfinity`. -/
theorem gSol_eq {τ : ℂ} (hτ : ‖e τ‖ < 1) (l : Fin (n + 1)) :
    gSol l z p τ = residueConst (e τ) (a p) (b τ p) l * (-(pochInf (e τ) (e τ)) ^ 3 / jacobiTheta (a p l) (e τ)) *
      jacobiTheta (a p l * e z) (e τ) / jacobiTheta (e z) (e τ) *
      (∏ i, pochInf (e τ) (a p i) / pochInf (e τ) (b τ p i)) *
      seriesAtInfinity (e τ) (a p) (b τ p) l ((∏ i, b τ p i / a p i) / e z) := by
  have a_ne : ∀ (p : Param n) (i : Fin (n + 1)), a p i ≠ 0 := fun _ _ => e_ne_zero _
  have qPochInf_eq : ∀ x q : ℂ, qPochInf x q = pochInf q x := fun _ _ => rfl
  have hQ : pochInf (e τ) (e τ) ≠ 0 := pochInf_ne_zero hτ hτ
  have ha := a_ne p l
  have hz := e_ne_zero z
  have harg : e τ * (∏ i : Fin n, e (p.2 i)) / ((∏ i, a p i) * e z) = (∏ i, b τ p i / a p i) / e z := by
    rw [prod_div_distrib, Fin.prod_univ_succ (b τ p), div_div]; rfl
  have hphi : phi (fun i => e τ * a p l / b τ p i) (fun i => e τ * a p l / a p (l.succAbove i)) (e τ)
      ((∏ i, b τ p i / a p i) / e z) = seriesAtInfinity (e τ) (a p) (b τ p) l ((∏ i, b τ p i / a p i) / e z) := by
    unfold phi seriesAtInfinity coeffAtInfinity
    refine tsum_congr fun k => ?_
    rw [Fin.prod_univ_succAbove (fun i => cPoch (e τ) (e τ * a p l / a p i) k) l, mul_div_cancel_right₀ _ ha,
      mul_comm (cPoch _ _ _)]
    rfl
  unfold gSol Aconst
  simp only
  rw [harg, hphi, show (e τ)⁻¹ * a p l * e z = (e τ)⁻¹ * (a p l * e z) by ring, theta_div hτ (mul_ne_zero ha hz),
    theta_div hτ hz, theta_div hτ ha]
  unfold residueConst
  rw [prod_erase_succAbove]
  simp only [qPochInf_eq, prod_div_distrib, prod_mul_distrib]
  generalize ∏ i : Fin n, pochInf (e τ) (a p (l.succAbove i) / a p l) = X1
  generalize ∏ i, pochInf (e τ) (b τ p i / a p l) = X2
  generalize ∏ i, pochInf (e τ) (a p i) = X3
  generalize ∏ i, pochInf (e τ) (b τ p i) = X4
  generalize seriesAtInfinity (e τ) (a p) (b τ p) l _ = X5
  generalize pochInf (e τ) (e τ) = Q at *
  generalize jacobiTheta (a p l * e z) (e τ) = T1
  generalize jacobiTheta (e z) (e τ) = T2
  generalize jacobiTheta (a p l) (e τ) = T3
  generalize a p l = A at *
  generalize e z = t at *
  simp only [div_eq_mul_inv, mul_inv, inv_neg]
  have k1 := mul_inv_cancel₀ ha; have k2 := mul_inv_cancel₀ hz; have k3 := mul_inv_cancel₀ hQ
  linear_combination (-(Q ^ 2 * T3⁻¹ * X1⁻¹ * X2 * X3 * X4⁻¹ * T1 * T2⁻¹ * X5)) * (t * t⁻¹ * k1 + k2 - k3)

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
