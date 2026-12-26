import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 54 of 61: `Mexp_shift`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 Mexp_shift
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

variable {n : ℕ} {τ : ℂ}

/-- The monodromy matrix (18) is invariant under `z ↦ z + τ`. -/
theorem Mexp_shift (hτ : ‖e τ‖ < 1) (z : ℂ) (p : Param n) : Mexp (z + τ) p τ = Mexp z p τ := by
  have a_ne : ∀ (p : Param n) (i : Fin (n + 1)), a p i ≠ 0 := fun _ _ => e_ne_zero _
  have b_ne : ∀ (p : Param n) (τ : ℂ) (i : Fin (n + 1)), b τ p i ≠ 0 := fun _ τ i =>
    Fin.cases (e_ne_zero τ) (fun _ => e_ne_zero _) i
  ext i j
  unfold Mexp
  change (if _ then _ else _) = if _ then _ else _
  by_cases h : j = 0
  · simp only [h, if_true]
  simp only [h, if_false]
  have hq := e_ne_zero τ; have hz := e_ne_zero z; have hb := b_ne p τ j; have ha := a_ne p i
  rw [e_add]
  have s : ∀ {y : ℂ}, y ≠ 0 → jacobiTheta (y * (e z * e τ)) (e τ) = -(e τ * (y * e z))⁻¹ * jacobiTheta (y * e z) (e τ) := by
    intro y hy
    have h0 := mul_ne_zero hy hz
    rw [theta_shift hq hτ h0, show y * (e z * e τ) = e τ * (y * e z) by ring]
    generalize jacobiTheta (e τ * (y * e z)) (e τ) = T
    rw [← mul_assoc, neg_mul_neg, inv_mul_cancel₀ (mul_ne_zero hq h0), one_mul]
  have s1 := s one_ne_zero
  rw [one_mul, one_mul] at s1
  rw [s hb, s (div_ne_zero ha hb), s ha, s1]
  generalize jacobiTheta (b τ p j * e z) (e τ) = T1
  generalize jacobiTheta (a p i / b τ p j * e z) (e τ) = T2
  generalize jacobiTheta (a p i * e z) (e τ) = T3
  generalize jacobiTheta (e z) (e τ) = T4
  generalize jacobiTheta (a p i) (e τ) = T5
  generalize jacobiTheta (b τ p j) (e τ) = T6
  generalize jacobiTheta (a p i / b τ p j) (e τ) = T7
  generalize qPochInf (e τ) (e τ) = Q
  generalize a p i = A at *
  generalize b τ p j = B at *
  generalize e z = t at *
  generalize e τ = q at *
  have hc : (q * (B * t))⁻¹ * (q * (A / B * t))⁻¹ = (q * t)⁻¹ * (q * (A * t))⁻¹ := by
    rw [← mul_inv, ← mul_inv]; congr 1
    have := div_mul_cancel₀ A hb
    linear_combination (q ^ 2 * t ^ 2) * this
  have h0 : (q * t)⁻¹ * (q * (A * t))⁻¹ ≠ 0 :=
    mul_ne_zero (inv_ne_zero (mul_ne_zero hq hz)) (inv_ne_zero (mul_ne_zero hq (mul_ne_zero ha hz)))
  rw [show Q ^ 3 * (-(q * (B * t))⁻¹ * T1) * (-(q * (A / B * t))⁻¹ * T2) * T5 =
      ((q * (B * t))⁻¹ * (q * (A / B * t))⁻¹) * (Q ^ 3 * T1 * T2 * T5) by ring, hc,
    show -(q * t)⁻¹ * T4 * (-(q * (A * t))⁻¹ * T3) * T6 * T7 =
      ((q * t)⁻¹ * (q * (A * t))⁻¹) * (T4 * T3 * T6 * T7) by ring, mul_div_mul_left _ _ h0]

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
