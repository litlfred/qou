/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.SeriesSucc

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `theta_ratio_shift`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `theta_ratio_shift`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ}

/-- parameters off the resonances, in terms of `a`, `b`, `q` -/
structure Separated (A B : Fin (n + 1) → ℂ) (q : ℂ) : Prop where
  q0 : q ≠ 0
  q1 : ‖q‖ < 1
  b0 : ∀ i, B i ≠ 0
  bq : B 0 = q
  bb : ∀ i j, i ≠ j → ∀ m : ℤ, B i ≠ B j * q ^ m
  ab : ∀ i j, ∀ m : ℤ, A i ≠ B j * q ^ m

/-- the constant `B_j` -/
noncomputable def nodeConst (A B : Fin (n + 1) → ℂ) (q : ℂ) (j : Fin (n + 1)) : ℂ :=
  if j = 0 then 1 else (∏ i, qPochInf (A i) q * qPochInf (q * B i / B j) q /
    (qPochInf (q * A i / B j) q * qPochInf (B i) q)) * qPochInf q q ^ 3 / jacobiTheta (q⁻¹ * B j) q

/-- the solution of the `j`-th node -/
noncomputable def nodeSol (A B : Fin (n + 1) → ℂ) (q : ℂ) (j : Fin (n + 1)) (t : ℂ) : ℂ :=
  nodeConst A B q j * (jacobiTheta (q⁻¹ * B j * t) q / jacobiTheta t q) *
    qhCont (nodeParam A B q j t)

theorem theta_ratio_shift {q x t : ℂ} (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (hx : x ≠ 0) (ht : t ≠ 0) :
    jacobiTheta (q⁻¹ * x * (q * t)) q / jacobiTheta (q * t) q
      = q / x * (jacobiTheta (q⁻¹ * x * t) q / jacobiTheta t q) := by
  rw [show q⁻¹ * x * (q * t) = q * (q⁻¹ * x * t) by ring, jacobiTheta_mul_q ht hq0 hq,
    jacobiTheta_mul_q (mul_ne_zero (mul_ne_zero (inv_ne_zero hq0) hx) ht) hq0 hq]
  generalize jacobiTheta (q⁻¹ * x * t) q = X
  generalize jacobiTheta t q = T
  by_cases hT : T = 0
  · simp [hT]
  · field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
