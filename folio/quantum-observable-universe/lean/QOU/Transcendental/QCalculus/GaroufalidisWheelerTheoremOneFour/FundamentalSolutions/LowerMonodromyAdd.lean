/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FundamentalSolutions.ThetaRatioAdd

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerMonodromy_add`

`U = V M` for the continued `U`, for `|q| < 1` and for `|q| > 1`.

Archimedean step: T3 `lowerMonodromy_add`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant kappaU kappaV img gSol Mexp)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (Mexp_nat)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open scoped MatrixGroups

variable {n : ℕ} {σ : ℂ}

/-- **The monodromy matrix is elliptic**: invariant under `z ↦ z + σ`. -/
theorem lowerMonodromy_add (h : 0 < σ.im) (l j : Fin (n + 1)) (z : ℂ) (p : Param n) : lowerMonodromy l j (z + σ) p σ = lowerMonodromy l j z p σ := by
  unfold lowerMonodromy
  rw [thetaRatio_add h (z + p.1 l) z (by ring) rfl]
  refine Fin.cases ?_ (fun j => ?_) j
  · simp only [Fin.cases_zero]
    rw [thetaRatio_add h (z + formShift p - p.1 l) (z + formShift p) (x' := z + σ + formShift p - p.1 l) (y' := z + σ + formShift p) (by ring) (by ring)]
    have key : e (z - (z + p.1 l)) * e (z + formShift p - (z + formShift p - p.1 l)) = 1 := by rw [← e_add, ← e_zero']; congr 1; ring
    linear_combination ((monodromyDiag l p σ)⁻¹ * thetaRatio (z + p.1 l) z σ * thetaRatio (z + formShift p - p.1 l) (z + formShift p) σ) * key
  · simp only [Fin.cases_succ]
    rw [thetaRatio_add h z (z + p.2 j) (x' := z + σ) (y' := z + σ + p.2 j) rfl (by ring), thetaRatio_add h (z + formShift p + p.2 j - p.1 l) (z + formShift p) (x' := z + σ + formShift p + p.2 j - p.1 l) (y' := z + σ + formShift p) (by ring) (by ring)]
    have key : e (z - (z + p.1 l)) * e (z + p.2 j - z) * e (z + formShift p - (z + formShift p + p.2 j - p.1 l)) = 1 := by rw [← e_add, ← e_add, ← e_zero']; congr 1; ring
    linear_combination (-(monodromyDiag l p σ)⁻¹ * thetaRatio (z + p.1 l) z σ * (halfTheta (p.2 j) σ / MathlibExt.QPochhammerTheta.qPochInf (e σ) (e σ) ^ 3) * thetaRatio (p.1 l) (p.2 j - p.1 l) σ * monodromyCoef j p σ *
      thetaRatio z (z + p.2 j) σ * thetaRatio (z + formShift p + p.2 j - p.1 l) (z + formShift p) σ) * key

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
