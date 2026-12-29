/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerMonodromyModular.SigQS

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerMonodromy_S`

The monodromy matrix for `|q| > 1`, as a quotient of theta functions, and its modular law.

Archimedean step: T3 `lowerMonodromy_S`
-/

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT jfac_mul actT_mul)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b kappaU Mexp euler_cube_S)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf)

open scoped MatrixGroups

variable {n : ℕ}

variable (z : ℂ) (p : Param n) {τ : ℂ}

/-- **The inversion law**: weight `0` in the first column, `-1` in the others. -/
theorem lowerMonodromy_S (h : 0 < τ.im) (l j : Fin (n + 1)) : lowerMonodromy l j (z / τ) (τ⁻¹ • p) (-1 / τ) = τ ^ (-kappaU j) * lowerMonodromy l j z p τ := by
  have h0 : τ ≠ 0 := fun h1 => by simp [h1] at h
  have s1 : ∀ k, (τ⁻¹ • p).1 k = p.1 k / τ := fun k => by simp [div_eq_inv_mul]
  have s2 : ∀ k, (τ⁻¹ • p).2 k = p.2 k / τ := fun k => by simp [div_eq_inv_mul]
  unfold lowerMonodromy
  rw [s_img p z τ, monodromyDiag_S p h0, mul_inv, ← e_neg]
  simp only [s1, s2]
  rw [thetaRatio_S (z + p.1 l) z h0 (by ring) rfl]
  refine Fin.cases ?_ (fun j => ?_) j
  · simp only [Fin.cases_zero, kappaU, if_true, neg_zero, zpow_zero, one_mul]
    rw [thetaRatio_S (z + formShift p - p.1 l) (z + formShift p) h0 (by ring) rfl]
    have key : e (-((2 * p.1 l ^ 2 - 2 * p.1 l * formShift p) / (2 * τ))) * e (((z + p.1 l) ^ 2 - z ^ 2) / (2 * τ)) * e (((z + formShift p - p.1 l) ^ 2 - (z + formShift p) ^ 2) / (2 * τ)) = 1 := by
      rw [← e_add, ← e_add, ← e_zero']; congr 1; ring
    linear_combination ((monodromyDiag l p τ)⁻¹ * thetaRatio (z + p.1 l) z τ * thetaRatio (z + formShift p - p.1 l) (z + formShift p) τ) * key
  · simp only [Fin.cases_succ, kappaU, Fin.succ_ne_zero, if_false, zpow_neg, zpow_one]
    rw [sigQ_S _ h, monodromyCoef_S p h0, thetaRatio_S (p.1 l) (p.2 j - p.1 l) h0 rfl (by ring), thetaRatio_S z (z + p.2 j) h0 rfl (by ring),
      thetaRatio_S (z + formShift p + p.2 j - p.1 l) (z + formShift p) h0 (by ring) rfl]
    have key : e (-((2 * p.1 l ^ 2 - 2 * p.1 l * formShift p) / (2 * τ))) * e (((z + p.1 l) ^ 2 - z ^ 2) / (2 * τ)) * e (p.2 j ^ 2 / (2 * τ)) *
        e ((p.1 l ^ 2 - (p.2 j - p.1 l) ^ 2) / (2 * τ)) * e (-(2 * p.2 j * formShift p) / (2 * τ)) * e ((z ^ 2 - (z + p.2 j) ^ 2) / (2 * τ)) *
        e (((z + formShift p + p.2 j - p.1 l) ^ 2 - (z + formShift p) ^ 2) / (2 * τ)) = 1 := by
      simp only [← e_add]; rw [← e_zero']; congr 1; ring
    linear_combination (-(monodromyDiag l p τ)⁻¹ * thetaRatio (z + p.1 l) z τ * τ⁻¹ * (halfTheta (p.2 j) τ / qPochInf (e τ) (e τ) ^ 3) * thetaRatio (p.1 l) (p.2 j - p.1 l) τ * monodromyCoef j p τ *
      thetaRatio z (z + p.2 j) τ * thetaRatio (z + formShift p + p.2 j - p.1 l) (z + formShift p) τ) * key

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
