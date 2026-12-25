/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.LowerWronskUnit

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerCocycle_mul`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `lowerCocycle_mul`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash cutPlane entries_det jfac_mul actT_mul latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant kappaU img IsModularOffResonant BothLoci)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta)

open scoped MatrixGroups

variable {n : ℕ}

theorem lowerCocycle_mul (γ σ : SL(2, ℤ)) {z τ : ℂ} {p : Param n} (h1 : jfac σ τ ≠ 0)
    (hU : IsUnit (lowerWronsk (z / jfac σ τ) ((jfac σ τ)⁻¹ • p) (actT σ τ))) :
    lowerCocycle (γ * σ) z p τ = lowerCocycle γ (z / jfac σ τ) ((jfac σ τ)⁻¹ • p) (actT σ τ) * lowerCocycle σ z p τ := by
  unfold lowerCocycle
  have a1 : z / jfac σ τ / jfac γ (actT σ τ) = z / (jfac γ (actT σ τ) * jfac σ τ) := by rw [div_div, mul_comm]
  have a2 : (jfac γ (actT σ τ))⁻¹ • (jfac σ τ)⁻¹ • p = (jfac γ (actT σ τ) * jfac σ τ)⁻¹ • p := by rw [smul_smul, mul_inv]
  have a3 : (fun i : Fin (n + 1) => jfac γ (actT σ τ) ^ kappaU i * jfac σ τ ^ kappaU i) = fun i => (jfac γ (actT σ τ) * jfac σ τ) ^ kappaU i :=
    funext fun i => (mul_zpow _ _ _).symm
  rw [jfac_mul γ σ h1, actT_mul γ σ h1, ← mul_assoc, ← mul_assoc, Ring.inverse_mul_cancel_right _ _ hU, mul_assoc _ (scale _) (scale _), scale_mul, a1, a2, a3]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
