/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.OneSubNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `nodeConst_denom`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `nodeConst_denom`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {A B : Fin (n + 1) → ℂ} {q t β : ℂ}

namespace Separated

/-- The constants of the nodes `j ≠ i`. -/
theorem nodeConst_denom {i j : Fin (n + 1)} (h' : Separated A (Function.update B i β) q)
    (hi : i ≠ 0) (hij : j ≠ i) (hB : B i = q * β) :
    nodeConst A B q j * (1 - β * (q / B j))
      = (1 - β) * nodeConst A (Function.update B i β) q j := by
  have hb := h'.one_sub_ne hi
  have hr := h'.ratio_zero
  rw [Function.update_self] at hb
  rw [Function.update_of_ne hi.symm] at hr
  by_cases hj : j = 0
  · subst hj; simp [nodeConst, hr]
  · have h1 := sub_ne_zero.2 (h'.lower_ne hij.symm 0).symm
    rw [Function.update_self, Function.update_of_ne hij, pow_zero, mul_one] at h1
    have e := prod_erase_update (M := ℂ) (fun m x => qPochInf (A m) q * qPochInf (q * x / B j) q /
      (qPochInf (q * A m / B j) q * qPochInf x q)) B i β
    beta_reduce at e
    rw [nodeConst, nodeConst, if_neg hj, if_neg hj, ← mul_prod_erase univ _ (mem_univ i),
      ← mul_prod_erase univ (fun m => _ * qPochInf (q * Function.update B i β m / _) q / _)
        (mem_univ i), Function.update_self, Function.update_of_ne hij,
      e,
      qPochInf_eq_mul_shift β h'.q1, qPochInf_eq_mul_shift (q * β / B j) h'.q1, hB,
      show q * β / B j = β * (q / B j) by ring, show β * q = q * β by ring,
      show β * (q / B j) * q = q * (q * β) / B j by ring]
    generalize 1 - β * (q / B j) = u at *
    generalize 1 - β = v at *
    generalize qPochInf (q * (q * β) / B j) q = x1
    generalize qPochInf (q * β) q = x2
    generalize ∏ m ∈ univ.erase i, qPochInf (A m) q * qPochInf (q * B m / B j) q /
      (qPochInf (q * A m / B j) q * qPochInf (B m) q) = x3
    generalize qPochInf (q * A i / B j) q = x4
    generalize qPochInf (A i) q = x5
    generalize jacobiTheta _ q = x6
    generalize qPochInf q q = x7
    field_simp

end Separated

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
