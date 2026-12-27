/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.NodeSolDenomOfNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `nodeConst_self`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `nodeConst_self`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {A B : Fin (n + 1) → ℂ} {q t β : ℂ}

namespace Separated

/-- The constants of the node `i`. -/
theorem nodeConst_self {i : Fin (n + 1)} (h : Separated A B q)
    (h' : Separated A (Function.update B i β) q) (hi : i ≠ 0) (hB : B i = q * β) (h0 : t ≠ 0) :
    nodeConst A B q i * (jacobiTheta (q⁻¹ * B i * t) q / jacobiTheta t q) *
        (t * (∏ m, (1 - q * A m / B i)) / ∏ m ∈ univ.erase i, (1 - q * B m / B i))
      = (1 - β) * (nodeConst A (Function.update B i β) q i *
        (jacobiTheta (q⁻¹ * β * t) q / jacobiTheta t q)) := by
  have hq := h.q0
  have hb := h'.one_sub_ne hi
  have hb0 := h'.b0 i
  rw [Function.update_self] at hb hb0
  have e : ∀ x : ℂ, q * x / B i = x / β := fun x => by rw [hB]; field_simp
  have hA : ∀ m, 1 - A m / β ≠ 0 := fun m => by
    have := h.numer_ne m i
    rwa [show A m * (q / B i) = q * A m / B i by ring, e] at this
  have hB' : ∀ m ∈ univ.erase i, 1 - B m / β ≠ 0 := fun m hm => by
    have := sub_ne_zero.2 (h.lower_ne (ne_of_mem_erase hm) 0).symm
    rwa [pow_zero, mul_one, show B m * (q / B i) = q * B m / B i by ring, e] at this
  have c1 : (∏ m, qPochInf (A m) q * qPochInf (q * B m / B i) q /
      (qPochInf (q * A m / B i) q * qPochInf (B m) q)) *
        ((∏ m, (1 - q * A m / B i)) / ∏ m ∈ univ.erase i, (1 - q * B m / B i))
      = (1 - β) * ∏ m, qPochInf (A m) q * qPochInf (q * Function.update B i β m / β) q /
        (qPochInf (q * A m / β) q * qPochInf (Function.update B i β m) q) := by
    simp only [e]
    rw [← mul_prod_erase univ _ (mem_univ i), ← mul_prod_erase univ (fun m => 1 - A m / β)
      (mem_univ i), ← mul_prod_erase univ (fun m => _ * qPochInf (q * Function.update B i β m / _) q
        / _) (mem_univ i), Function.update_self]
    have e3 := prod_erase_update (M := ℂ) (fun m x => qPochInf (A m) q * qPochInf (q * x / β) q /
      (qPochInf (q * A m / β) q * qPochInf x q)) B i β
    beta_reduce at e3
    rw [e3]
    have c2 : (∏ m ∈ univ.erase i, qPochInf (A m) q * qPochInf (B m / β) q /
        (qPochInf (A m / β) q * qPochInf (B m) q)) *
        ((∏ m ∈ univ.erase i, (1 - A m / β)) / ∏ m ∈ univ.erase i, (1 - B m / β))
        = ∏ m ∈ univ.erase i, qPochInf (A m) q * qPochInf (q * B m / β) q /
          (qPochInf (q * A m / β) q * qPochInf (B m) q) := by
      rw [← prod_div_distrib, ← prod_mul_distrib]
      refine prod_congr rfl fun m hm => ?_
      have h1 := hA m
      have h2 := hB' m hm
      rw [qPochInf_eq_mul_shift (B m / β) h.q1, qPochInf_eq_mul_shift (A m / β) h.q1,
        show B m / β * q = q * B m / β by ring, show A m / β * q = q * A m / β by ring]
      generalize 1 - A m / β = u at *
      generalize 1 - B m / β = v at *
      field_simp
    rw [← c2]
    have h1 := hA i
    rw [qPochInf_eq_mul_shift (A i / β) h.q1, qPochInf_eq_mul_shift β h.q1, hB,
      show A i / β * q = q * A i / β by ring, show β * q = q * β by ring]
    generalize ∏ m ∈ univ.erase i, qPochInf (A m) q * qPochInf (B m / β) q /
      (qPochInf (A m / β) q * qPochInf (B m) q) = X
    generalize ∏ m ∈ univ.erase i, (1 - A m / β) = Y
    generalize ∏ m ∈ univ.erase i, (1 - B m / β) = Z
    rw [mul_div_assoc q β β, div_self hb0, mul_one]
    generalize 1 - A i / β = u at *
    generalize 1 - β = v at *
    field_simp
  have t1 : jacobiTheta (q⁻¹ * β * t) q = -(β * t) * jacobiTheta (β * t) q := by
    rw [mul_assoc, jacobiTheta_div_q (mul_ne_zero hb0 h0) hq h.q1]
  have t2 : jacobiTheta (q⁻¹ * β) q = -β * jacobiTheta β q := jacobiTheta_div_q hb0 hq h.q1
  rw [nodeConst, nodeConst, if_neg hi, if_neg hi, Function.update_self, t1, t2,
    show q⁻¹ * B i = β by rw [hB]; field_simp]
  have t3 : -(β * t) * jacobiTheta (β * t) q / jacobiTheta t q * (jacobiTheta (β) q)⁻¹ * (-β)⁻¹
      = t * (jacobiTheta (β * t) q / jacobiTheta t q) * (jacobiTheta (β) q)⁻¹ := by
    field_simp
  simp only [div_eq_mul_inv, mul_inv] at c1 t3 ⊢
  linear_combination (qPochInf q q ^ 3 * t * (jacobiTheta (β * t) q * (jacobiTheta t q)⁻¹) *
    (jacobiTheta β q)⁻¹) * c1 - ((1 - β) * (∏ m, qPochInf (A m) q *
      qPochInf (q * Function.update B i β m * β⁻¹) q * ((qPochInf (q * A m * β⁻¹) q)⁻¹ *
      (qPochInf (Function.update B i β m) q)⁻¹)) * qPochInf q q ^ 3) * t3

end Separated

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
