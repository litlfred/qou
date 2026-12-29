/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerMonodromyModular.MonodromyDiagS

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `monodromyCoef_S`

The monodromy matrix for `|q| > 1`, as a quotient of theta functions, and its modular law.

Archimedean step: T3 `monodromyCoef_S`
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

theorem monodromyCoef_S (h0 : τ ≠ 0) (j : Fin n) : monodromyCoef j (τ⁻¹ • p) (-1 / τ) = e (-(2 * p.2 j * formShift p) / (2 * τ)) * monodromyCoef j p τ := by
  have s1 : ∀ k, (τ⁻¹ • p).1 k = p.1 k / τ := fun k => by simp [div_eq_inv_mul]
  have s2 : ∀ k, (τ⁻¹ • p).2 k = p.2 k / τ := fun k => by simp [div_eq_inv_mul]
  have f1 : ∀ k, (if k = j then 1 else thetaRatio (p.2 k / τ) (p.2 j / τ - p.2 k / τ) (-1 / τ)) =
      e ((if k = j then 0 else p.2 k ^ 2 - (p.2 j - p.2 k) ^ 2) / (2 * τ)) * if k = j then 1 else thetaRatio (p.2 k) (p.2 j - p.2 k) τ := fun k => by
    split_ifs
    · rw [zero_div, e_zero', one_mul]
    · exact thetaRatio_S _ _ h0 rfl (by ring)
  unfold monodromyCoef
  simp only [s1, s2]
  rw [Finset.prod_congr rfl fun k _ => f1 k, Finset.prod_congr rfl fun k _ => thetaRatio_S (p.2 j - p.1 k) (p.1 k) h0 (by ring) rfl, Finset.prod_mul_distrib, Finset.prod_mul_distrib, e_prod, e_prod]
  have key : ∑ k, ((p.2 j - p.1 k) ^ 2 - p.1 k ^ 2) / (2 * τ) + ∑ k, (if k = j then 0 else p.2 k ^ 2 - (p.2 j - p.2 k) ^ 2) / (2 * τ) = -(2 * p.2 j * formShift p) / (2 * τ) := by
    have k1 : ∑ k, (if k = j then 0 else p.2 k ^ 2 - (p.2 j - p.2 k) ^ 2) = -(n * p.2 j ^ 2) + 2 * p.2 j * ∑ k, p.2 k - p.2 j ^ 2 := by
      have : ∀ k, (if k = j then 0 else p.2 k ^ 2 - (p.2 j - p.2 k) ^ 2) = (-p.2 j ^ 2 + 2 * p.2 j * p.2 k) - if k = j then p.2 j ^ 2 else 0 := fun k => by
        split_ifs with hk
        · subst hk; ring
        · ring
      rw [Finset.sum_congr rfl fun k _ => this k, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_ite_eq' _ _ _]
      simp
    have k2 : ∑ k, ((p.2 j - p.1 k) ^ 2 - p.1 k ^ 2) = (n + 1) * p.2 j ^ 2 - 2 * p.2 j * ∑ k, p.1 k := by
      rw [Finset.sum_congr rfl fun k _ => (show (p.2 j - p.1 k) ^ 2 - p.1 k ^ 2 = p.2 j ^ 2 - 2 * p.2 j * p.1 k by ring), Finset.sum_sub_distrib, ← Finset.mul_sum]
      simp
    rw [← Finset.sum_div, ← Finset.sum_div, k1, k2, ← add_div]
    unfold formShift
    congr 1; ring
  rw [← key, e_add]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
