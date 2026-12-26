/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerMonodromyModular.LowerMonodromyModular

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerMonodromy_modular_low`

The monodromy matrix for `|q| > 1`, as a quotient of theta functions, and its modular law.

Archimedean step: T3 `lowerMonodromy_modular_low`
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

/-- The same law on the lower half plane, for `τ ↦ -τ`. -/
theorem lowerMonodromy_modular_low (γ : SL(2, ℤ)) (z : ℂ) (p : Param n) {τ : ℂ} (h : τ.im < 0) (l j : Fin (n + 1)) :
    lowerMonodromy l j (z / jfac γ τ) ((jfac γ τ)⁻¹ • p) (-actT γ τ) = jfac γ τ ^ (-kappaU j) * lowerMonodromy l j z p (-τ) := by
  have up : ∀ {τ : ℂ}, τ.im < 0 → 0 < (-τ).im := fun h => by rw [neg_im]; linarith
  have par : ∀ (x : ℂ × Param n) (σ : ℂ), 0 < σ.im → lowerMonodromy l j (-x).1 (-x).2 σ = (-1) ^ (-kappaU j) * lowerMonodromy l j x.1 x.2 σ := fun x σ hσ => by
    have h1 := lowerMonodromy_modular (-1) x.1 x.2 hσ l j
    rw [show jfac (-1 : SL(2, ℤ)) σ = -1 by simp [jfac], show actT (-1 : SL(2, ℤ)) σ = σ by simp [actT, nfac, jfac], inv_neg, inv_one, neg_smul, one_smul, div_neg, div_one] at h1
    exact h1
  have := law_of_ST (E := ℂ × Param n) (G := fun x τ => lowerMonodromy l j x.1 x.2 (-τ)) (w := -kappaU j) (H := {τ | τ.im < 0}) (fun γ _ h => jfac_ne_low γ h) (fun γ _ h => actT_im_low γ h)
    (fun x τ _ => by
      show lowerMonodromy l j x.1 x.2 (-(τ + 1)) = lowerMonodromy l j x.1 x.2 (-τ)
      rw [← lowerMonodromy_T x.1 x.2 l j (τ := -(τ + 1))]; congr 1; ring)
    (fun x τ hτ => by
      have h1 := lowerMonodromy_S x.1 x.2 (up hτ) l j
      have h2 := par ((-τ)⁻¹ • x) (-1 / -τ) (by have := actT_im ModularGroup.S (up hτ); simpa [actT, nfac, jfac, ModularGroup.S] using this)
      rw [← smul_neg, inv_neg, neg_smul_neg] at h2
      show lowerMonodromy l j (τ⁻¹ • x).1 (τ⁻¹ • x).2 (-(-1 / τ)) = _
      rw [show -(-1 / τ) = -1 / -τ by rw [div_neg], h2, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, neg_mul, ← div_eq_inv_mul, ← div_neg, ← inv_neg, h1, ← mul_assoc, ← mul_zpow]
      congr 2; ring) γ (z, p) τ h
  simpa only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, ← div_eq_inv_mul] using this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
