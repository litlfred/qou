import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.FactorNe
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.NumeratorNeZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.DenominatorNeZero

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 59 of 61: `nonResonant_of_isUnit`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 nonResonant_of_isUnit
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

variable {n : ℕ} {z : ℂ} {p : Param n} {τ : ℂ}

/-- Invertible Wronskians put the parameters off the resonances. -/
theorem nonResonant_of_isUnit (hτ : ‖e τ‖ < 1) (hU : IsUnit (U z p τ).det) (hV : IsUnit (V z p τ).det) (j : Fin (n + 1)) :
    NonResonant p τ j := by
  have a_ne : ∀ (p : Param n) (i : Fin (n + 1)), a p i ≠ 0 := fun _ _ => e_ne_zero _
  have b_ne : ∀ (p : Param n) (τ : ℂ) (i : Fin (n + 1)), b τ p i ≠ 0 := fun _ τ i =>
    Fin.cases (e_ne_zero τ) (fun _ => e_ne_zero _) i
  have hq := e_ne_zero τ
  have A := numerator_ne_zero hτ hV
  have hpow : ∀ r m : ℕ, e τ ^ r = e τ ^ m → r = m := by
    intro r m h
    have h' := congrArg norm h
    rw [norm_pow, norm_pow] at h'
    exact pow_right_injective₀ (norm_pos_iff.2 hq) hτ.ne h'
  have key : ∀ i k (r m : ℕ), r ≤ m → a p i * e τ ^ r = a p k * e τ ^ m → i = k ∧ r = m := by
    intro i k r m hrm h
    by_cases hik : i = k
    · subst hik; exact ⟨rfl, hpow r m (mul_left_cancel₀ (a_ne p i) h)⟩
    · exfalso
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hrm
      have h1 : a p i = a p k * e τ ^ d := by
        refine mul_right_cancel₀ (pow_ne_zero r hq) ?_
        rw [h, pow_add]; ring
      refine factor_ne hτ ((A i).2.2.1 k (Ne.symm hik)) d ?_
      rw [div_mul_eq_mul_div, ← h1, div_self (a_ne p i), sub_self]
  have b0 : b τ p 0 = e τ := rfl
  refine ⟨fun i k r m h => ?_, fun i s h => ?_, fun i m => ?_, fun i => (A i).1, (A 0).2.2.2.2.2, fun hj => (denominator_ne_zero hU hτ hj).1⟩
  · rcases le_total r m with hrm | hrm
    · exact key i k r m hrm h
    · obtain ⟨h1, h2⟩ := key k i m r hrm h.symm; exact ⟨h1.symm, h2.symm⟩
  · rcases le_or_gt s 0 with hs | hs
    · obtain ⟨m, rfl⟩ : ∃ m : ℕ, s = -(m : ℤ) := ⟨s.natAbs, by omega⟩
      refine factor_ne hτ ((A i).2.2.2.2.1 j) m ?_
      rw [← h, zpow_neg, zpow_natCast, mul_div_cancel_left₀ _ (a_ne p i), inv_mul_cancel₀ (pow_ne_zero m hq), sub_self]
    · obtain ⟨m, rfl⟩ : ∃ m : ℕ, s = (m : ℤ) + 1 := ⟨(s - 1).natAbs, by omega⟩
      rw [zpow_add_one₀ hq, zpow_natCast] at h
      by_cases hj : j = 0
      · subst hj
        refine factor_ne hτ ((A i).2.2.2.1 i) m ?_
        rw [b0, ← mul_assoc] at h
        rw [mul_eq_right₀ hq |>.1 h, sub_self]
      · refine factor_ne hτ ((denominator_ne_zero hU hτ hj).2.2 i) m ?_
        rw [div_mul_eq_mul_div, show e τ * a p i * e τ ^ m = a p i * (e τ ^ m * e τ) by ring, h, div_self (b_ne p τ j), sub_self]
  · by_cases hj : j = 0
    · subst hj
      rw [b0, mul_div_cancel_left₀ _ hq]
      exact factor_ne hτ ((A 0).2.2.2.2.2 i) m
    · exact factor_ne hτ ((denominator_ne_zero hU hτ hj).2.1 i) m

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
