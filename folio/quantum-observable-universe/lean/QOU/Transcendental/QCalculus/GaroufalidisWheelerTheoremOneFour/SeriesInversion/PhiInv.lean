/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometric
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFourBothHalfPlanes
import QOU.Transcendental.QCalculus.GaroufalidisWheelerLowerInfinity
import QOU.Core.GaroufalidisWheeler.BaseInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `phi_inv`

The q-hypergeometric series at `q` is the series at `q⁻¹` with the inverse parameters.

Archimedean step: T3 `phi_inv`
-/

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (qPochFin phi)

variable {n : ℕ}

/-- **The q-hypergeometric series at `q` is the series at `q⁻¹`** with the inverse parameters, term by term. -/
theorem phi_inv {q : ℂ} (hq : q ≠ 0) {A : Fin (n + 1) → ℂ} {B : Fin n → ℂ} (integrand : ∀ i, A i ≠ 0) (hB : ∀ i, B i ≠ 0) (t : ℂ) :
    phi A B q t = phi (fun i => (A i)⁻¹) (fun i => (B i)⁻¹) q⁻¹ (t * ((∏ i, A i) / (q * ∏ i, B i))) := by
  unfold phi
  refine tsum_congr fun k => ?_
  have h1 : ∀ x : ℂ, x ≠ 0 → qPochFin x q k = (∏ l ∈ Finset.range k, (-q ^ l)) * x ^ k * qPochFin x⁻¹ q⁻¹ k := fun x hx => by
    simpa using! qPochFinRing_inv (Units.mk0 x hx) (Units.mk0 q hq) k
  have h2 : (∏ l ∈ Finset.range k, (-q ^ l)) ≠ 0 := Finset.prod_ne_zero_iff.2 fun l _ => neg_ne_zero.2 (pow_ne_zero l hq)
  rw [Finset.prod_congr rfl fun i _ => h1 _ (integrand i), Finset.prod_congr rfl fun i _ => h1 _ (hB i), h1 q hq]
  simp only [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin, Finset.prod_pow, div_pow, mul_pow]
  generalize ∏ l ∈ Finset.range k, (-q ^ l) = c at *
  have h8 := pow_ne_zero n h2
  rw [show c ^ (n + 1) * (∏ i, A i) ^ k * (∏ i, qPochFin (A i)⁻¹ q⁻¹ k) = (c ^ n * c) * ((∏ i, A i) ^ k * ∏ i, qPochFin (A i)⁻¹ q⁻¹ k) by ring,
    show c ^ n * (∏ i, B i) ^ k * (∏ i, qPochFin (B i)⁻¹ q⁻¹ k) * (c * q ^ k * qPochFin q⁻¹ q⁻¹ k) =
      (c ^ n * c) * (((∏ i, B i) ^ k * q ^ k) * ((∏ i, qPochFin (B i)⁻¹ q⁻¹ k) * qPochFin q⁻¹ q⁻¹ k)) by ring,
    mul_div_mul_left _ _ (mul_ne_zero h8 h2), mul_comm (q ^ k), ← div_mul_div_comm]
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
