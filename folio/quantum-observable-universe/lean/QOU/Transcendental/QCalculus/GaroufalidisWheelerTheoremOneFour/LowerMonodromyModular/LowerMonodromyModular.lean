/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerMonodromyModular.LowerMonodromyT

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerMonodromy_modular`

The monodromy matrix for `|q| > 1`, as a quotient of theta functions, and its modular law.

Archimedean step: T3 `lowerMonodromy_modular`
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

/-- **The modular law** of the monodromy matrix for `|q| > 1`, for every `γ`. -/
theorem lowerMonodromy_modular (γ : SL(2, ℤ)) (z : ℂ) (p : Param n) {τ : ℂ} (h : 0 < τ.im) (l j : Fin (n + 1)) :
    lowerMonodromy l j (z / jfac γ τ) ((jfac γ τ)⁻¹ • p) (actT γ τ) = jfac γ τ ^ (-kappaU j) * lowerMonodromy l j z p τ := by
  have := law_of_ST (E := ℂ × Param n) (G := fun x τ => lowerMonodromy l j x.1 x.2 τ) (w := -kappaU j) (H := {τ | 0 < τ.im}) (fun γ _ h => jfac_ne γ h) (fun γ _ h => actT_im γ h)
    (fun x τ _ => lowerMonodromy_T x.1 x.2 l j) (fun x τ hτ => by simpa only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, ← div_eq_inv_mul] using lowerMonodromy_S x.1 x.2 hτ l j) γ (z, p) τ h
  simpa only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, ← div_eq_inv_mul] using this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
