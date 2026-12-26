/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerMonodromyModular.EZeroPrime

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `monodromyDiag_S`

The monodromy matrix for `|q| > 1`, as a quotient of theta functions, and its modular law.

Archimedean step: T3 `monodromyDiag_S`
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

theorem monodromyDiag_S (h : τ ≠ 0) (l : Fin (n + 1)) : monodromyDiag l (τ⁻¹ • p) (-1 / τ) = e ((2 * p.1 l ^ 2 - 2 * p.1 l * formShift p) / (2 * τ)) * monodromyDiag l p τ := by
  have s1 : ∀ k, (τ⁻¹ • p).1 k = p.1 k / τ := fun k => by simp [div_eq_inv_mul]
  have s2 : ∀ k, (τ⁻¹ • p).2 k = p.2 k / τ := fun k => by simp [div_eq_inv_mul]
  have f1 : ∀ k, (if k = l then 1 else thetaRatio (p.1 k / τ - p.1 l / τ) (p.1 k / τ) (-1 / τ)) =
      e ((if k = l then 0 else (p.1 k - p.1 l) ^ 2 - p.1 k ^ 2) / (2 * τ)) * if k = l then 1 else thetaRatio (p.1 k - p.1 l) (p.1 k) τ := fun k => by
    split_ifs
    · rw [zero_div, e_zero', one_mul]
    · exact thetaRatio_S _ _ h (by ring) rfl
  unfold monodromyDiag
  simp only [s1, s2]
  rw [Finset.prod_congr rfl fun k _ => f1 k, Finset.prod_congr rfl fun k _ => thetaRatio_S (p.2 k) (p.2 k - p.1 l) h rfl (by ring), Finset.prod_mul_distrib, Finset.prod_mul_distrib, e_prod, e_prod]
  have key : ∑ k, (if k = l then 0 else (p.1 k - p.1 l) ^ 2 - p.1 k ^ 2) / (2 * τ) + ∑ k, (p.2 k ^ 2 - (p.2 k - p.1 l) ^ 2) / (2 * τ) = (2 * p.1 l ^ 2 - 2 * p.1 l * formShift p) / (2 * τ) := by
    have k1 : ∑ k, (if k = l then 0 else (p.1 k - p.1 l) ^ 2 - p.1 k ^ 2) = n * p.1 l ^ 2 - 2 * p.1 l * (∑ k, p.1 k - p.1 l) := by
      have : ∀ k, (if k = l then 0 else (p.1 k - p.1 l) ^ 2 - p.1 k ^ 2) = (p.1 l ^ 2 - 2 * p.1 l * p.1 k) - if k = l then -p.1 l ^ 2 else 0 := fun k => by
        split_ifs with hk
        · subst hk; ring
        · ring
      rw [Finset.sum_congr rfl fun k _ => this k, Finset.sum_sub_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_ite_eq' _ _ _]
      simp; ring
    have k2 : ∑ k, (p.2 k ^ 2 - (p.2 k - p.1 l) ^ 2) = -(n * p.1 l ^ 2) + 2 * p.1 l * ∑ k, p.2 k := by
      rw [Finset.sum_congr rfl fun k _ => (show p.2 k ^ 2 - (p.2 k - p.1 l) ^ 2 = -p.1 l ^ 2 + 2 * p.1 l * p.2 k by ring), Finset.sum_add_distrib, ← Finset.mul_sum]
      simp
    rw [← Finset.sum_div, ← Finset.sum_div, k1, k2, ← add_div]
    unfold formShift
    congr 1; ring
  rw [← key, e_add]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
