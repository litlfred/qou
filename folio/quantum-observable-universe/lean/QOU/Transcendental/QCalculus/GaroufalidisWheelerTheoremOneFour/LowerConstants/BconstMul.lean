/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConstants.ThetaMul
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `Bconst_mul`

The constants of the solutions at `q` and at `q⁻¹`.

Archimedean step: T3 `Bconst_mul`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

open MathlibExt.QPochhammerTheta

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

variable {n : ℕ}

/-- **The product of the constants** at `q` and at `q⁻¹`. -/
theorem Bconst_mul {τ : ℂ} (h : τ.im < 0) {p : Param n} (hp : OffResonant p τ) (hp' : OffResonant (inverseParam τ p) (-τ)) (j : Fin (n + 1)) :
    BconstLow j p τ * Bconst j (inverseParam τ p) (-τ) = dualitySign ℂ j * ((e τ)⁻¹ * b τ p j) * (nodeWeight (b τ p) j / nodeWeight (b τ p) 0) := by
  have hi : 0 < (-τ).im := by rw [neg_im]; linarith
  have h0 := e_ne_zero τ
  have hQ : e (-τ) = (e τ)⁻¹ := e_neg τ
  have hk0 := nodeWeight_ne (GenericParam_of hi hp') (0 : Fin (n + 1))
  rw [show nodeWeight (b (-τ) (inverseParam τ p)) 0 = nodeWeight (b τ p) 0 from nodeWeight_inverseParam τ p 0] at hk0
  have b0 : b τ p 0 = e τ := by simp [b]
  refine Fin.cases ?_ (fun j => ?_) j
  · simp only [BconstLow, Bconst, dualitySign, if_true]
    rw [b0, inv_mul_cancel₀ h0, div_self hk0]; norm_num
  have hb : ∀ i, b τ p i ≠ 0 := b_ne τ p
  have nQ : ‖(e τ)⁻¹‖ < 1 := by rw [← hQ]; exact norm_e_lt hi
  have nl : ∀ x : ℂ, OffLattice x τ → e x ≠ 1 := fun x hx h1 => by
    obtain ⟨m, hm⟩ := e_eq_one h1; exact hx m 0 (by rw [hm]; push_cast; ring)
  have c1 : ∀ i, a p i ≠ e τ := fun i h1 => nl (p.1 i - τ) (fun m k hk => hp.al i m (k + 1) (by push_cast; linear_combination hk)) (by
    rw [e_sub, div_eq_one_iff_eq h0]; exact h1)
  have c2 : ∀ i, e τ * a p i / b τ p j.succ ≠ e τ := fun i h1 => nl (shiftA p i - shiftB τ p j.succ) (hp.ab i j.succ) (by
    rw [e_sub, e_shiftA, e_shiftB, div_eq_one_iff_eq (hb _)]
    rw [div_eq_iff (hb _)] at h1; exact mul_left_cancel₀ h0 h1)
  have c3 : ∀ i, i ≠ j.succ → b τ p i / b τ p j.succ ≠ 1 := fun i hij h1 => nl (shiftB τ p i - shiftB τ p j.succ) (hp.bb i j.succ hij) (by
    rw [e_sub, e_shiftB, e_shiftB, h1])
  have c4 : ∀ i, i ≠ 0 → b τ p i / e τ ≠ 1 := fun i hi' h1 => nl (shiftB τ p i - shiftB τ p 0) (hp.bb i 0 hi') (by
    rw [e_sub, e_shiftB, e_shiftB, b0, h1])
  have z1 := Finset.prod_ne_zero_iff.1 (prod_a_ne hi hp')
  have z2 := Finset.prod_ne_zero_iff.1 (prod_ab_ne hi hp' j.succ)
  have z3 := Finset.prod_ne_zero_iff.1 (split_dual (GenericParam_of hi hp') j.succ).2
  have z4 := Finset.prod_ne_zero_iff.1 (prod_b_ne hi hp')
  have k2 : ∀ x y : ℂ, (e τ)⁻¹ * ((e τ)⁻¹ * x) / ((e τ ^ 2)⁻¹ * y) = x / y := fun x y => by
    rw [← mul_assoc, show (e τ)⁻¹ * (e τ)⁻¹ = (e τ ^ 2)⁻¹ by rw [sq, mul_inv], mul_div_mul_left _ _ (inv_ne_zero (pow_ne_zero 2 h0))]
  have k3 : ∀ x y : ℂ, (e τ)⁻¹ * ((e τ ^ 2)⁻¹ * x) / ((e τ ^ 2)⁻¹ * y) = (e τ)⁻¹ * (x / y) := fun x y => by
    rw [mul_div_assoc, mul_div_mul_left _ _ (inv_ne_zero (pow_ne_zero 2 h0))]
  have k4 : ∀ x y : ℂ, (e τ)⁻¹ * (e τ * x / y) = x / y := fun x y => by rw [mul_div_assoc, inv_mul_cancel_left₀ h0]
  simp only [a_inverseParam, b_inverseParam, hQ, k2, k3] at z1 z2 z3 z4
  have zq : qPochInf (e τ)⁻¹ (e τ)⁻¹ ≠ 0 := by
    have := z3 j.succ (Finset.mem_univ _); rwa [div_self (hb _), mul_one] at this
  have hx : (e τ)⁻¹ * b τ p j.succ ≠ 0 := mul_ne_zero (inv_ne_zero h0) (hb _)
  have hth : jacobiTheta ((e τ)⁻¹ * b τ p j.succ) (e τ)⁻¹ ≠ 0 := by
    have := th_ne_zero hi (x := p.2 j - τ) (fun m k hk => hp.bl j m (1 - k) (by push_cast; linear_combination hk))
    unfold th at this
    rwa [e_sub, hQ, div_eq_inv_mul] at this
  have t1 := theta_mul hx hth
  have term : ∀ i, pochLow (a p i) (e τ) * pochLow (e τ * b τ p i / b τ p j.succ) (e τ) / (pochLow (e τ * a p i / b τ p j.succ) (e τ) * pochLow (b τ p i) (e τ)) *
      (qPochInf ((e τ)⁻¹ * a p i) (e τ)⁻¹ * qPochInf ((e τ)⁻¹ * (b τ p i / b τ p j.succ)) (e τ)⁻¹ /
        (qPochInf (a p i / b τ p j.succ) (e τ)⁻¹ * qPochInf ((e τ ^ 2)⁻¹ * b τ p i) (e τ)⁻¹)) =
      (if i = j.succ then 1 else (1 - b τ p i / b τ p j.succ)⁻¹) / (if i = 0 then 1 else (1 - b τ p i / b τ p 0)⁻¹) := fun i => by
    have y1 := z1 i (Finset.mem_univ _)
    have y2 := z2 i (Finset.mem_univ _)
    have y3 := z3 i (Finset.mem_univ _)
    have y4 := z4 i (Finset.mem_univ _)
    have s1 : pochLow (e τ * b τ p i / b τ p j.succ) (e τ) * qPochInf ((e τ)⁻¹ * (b τ p i / b τ p j.succ)) (e τ)⁻¹ = if i = j.succ then 1 else (1 - b τ p i / b τ p j.succ)⁻¹ := by
      split_ifs with hij
      · rw [hij, mul_div_cancel_right₀ _ (hb _), div_self (hb _), mul_one, pochLow, if_pos rfl, inv_mul_cancel₀ zq]
      · have h5 := c3 i hij
        rw [pochLow_ne (fun h6 => h5 (by rw [mul_div_assoc] at h6; exact mul_left_cancel₀ h0 (h6.trans (mul_one _).symm))), k4, qPochInf_eq_mul_shift _ nQ, mul_comm _ (e τ)⁻¹,
          mul_inv, mul_assoc, inv_mul_cancel₀ y3, mul_one]
    have s2 : pochLow (b τ p i) (e τ) * qPochInf ((e τ ^ 2)⁻¹ * b τ p i) (e τ)⁻¹ = if i = 0 then 1 else (1 - b τ p i / b τ p 0)⁻¹ := by
      split_ifs with hi0
      · subst hi0
        rw [b0, pochLow, if_pos rfl, show (e τ ^ 2)⁻¹ * e τ = (e τ)⁻¹ by field_simp, inv_mul_cancel₀ zq]
      · have h5 := c4 i hi0
        rw [pochLow_ne (fun h6 => h5 (by rw [h6, div_self h0])), qPochInf_eq_mul_shift _ nQ, show (e τ)⁻¹ * b τ p i * (e τ)⁻¹ = (e τ ^ 2)⁻¹ * b τ p i by rw [sq, mul_inv]; ring,
          mul_inv, mul_assoc, inv_mul_cancel₀ y4, mul_one, b0, div_eq_inv_mul]
    rw [← s1, ← s2, pochLow_ne (c1 i), pochLow_ne (c2 i), k4]
    exact (show ∀ A B S T U StateParam : ℂ, A ≠ 0 → B ≠ 0 → A⁻¹ * S / (B⁻¹ * T) * (A * U / (B * StateParam)) = S * U / (T * StateParam) from fun A B S T U StateParam integrand hB => by field_simp) _ _ _ _ _ _ y1 y2
  have hB : BconstLow j.succ p τ * Bconst j.succ (inverseParam τ p) (-τ) = (∏ i, (if i = j.succ then 1 else (1 - b τ p i / b τ p j.succ)⁻¹) / (if i = 0 then 1 else (1 - b τ p i / b τ p 0)⁻¹)) *
      (thetaLow ((e τ)⁻¹ * b τ p j.succ) (e τ) * jacobiTheta ((e τ)⁻¹ * b τ p j.succ) (e τ)⁻¹)⁻¹ := by
    rw [← Finset.prod_congr rfl fun i _ => term i, Finset.prod_mul_distrib]
    simp only [BconstLow, Bconst, if_neg (Fin.succ_ne_zero j), a_inverseParam, b_inverseParam, hQ, k2, k3]
    rw [show (e τ)⁻¹⁻¹ * ((e τ ^ 2)⁻¹ * b τ p j.succ) = (e τ)⁻¹ * b τ p j.succ by field_simp, show pochLow (e τ) (e τ) = (qPochInf (e τ)⁻¹ (e τ)⁻¹)⁻¹ from if_pos rfl, mul_inv]
    exact (show ∀ X Y Q S T : ℂ, Q ≠ 0 → X * Q⁻¹ ^ 3 / S * (Y * Q ^ 3 / T) = X * Y * (S⁻¹ * T⁻¹) from fun X Y Q S T hQ => by field_simp) _ _ _ _ _ zq
  rw [hB, t1, Finset.prod_div_distrib, dualitySign, if_neg (Fin.succ_ne_zero j), nodeWeight, nodeWeight]
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
