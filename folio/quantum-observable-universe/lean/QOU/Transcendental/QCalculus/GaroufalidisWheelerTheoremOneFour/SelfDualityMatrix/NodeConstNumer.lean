/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.NodeSolSeries

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `nodeConst_numer`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `nodeConst_numer`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ}

variable {A B : Fin (n + 1) → ℂ} {q t : ℂ}

namespace Separated

theorem nodeConst_numer (h : Separated A B q) (i j : Fin (n + 1)) :
    nodeConst A B q j * (1 - A i * (q / B j))
      = (1 - A i) * nodeConst (Function.update A i (q * A i)) B q j := by
  by_cases hj : j = 0
  · subst hj; simp [nodeConst, h.ratio_zero]
  · have h1 := h.numer_ne i j
    have e := prod_erase_update (M := ℂ) (fun m x => qPochInf x q * qPochInf (q * B m / B j) q /
      (qPochInf (q * x / B j) q * qPochInf (B m) q)) A i (q * A i)
    beta_reduce at e
    rw [nodeConst, nodeConst, if_neg hj, if_neg hj, ← mul_prod_erase univ _ (mem_univ i),
      ← mul_prod_erase univ (fun i_1 => qPochInf (Function.update A i (q * A i) i_1) q * _ / _)
        (mem_univ i), Function.update_self,
      e,
      qPochInf_eq_mul_shift (A i) h.q1, qPochInf_eq_mul_shift (q * A i / B j) h.q1,
      show q * A i / B j = A i * (q / B j) by ring, show A i * q = q * A i by ring,
      show A i * (q / B j) * q = q * (q * A i) / B j by ring]
    generalize 1 - A i * (q / B j) = u at *
    field_simp

end Separated

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
