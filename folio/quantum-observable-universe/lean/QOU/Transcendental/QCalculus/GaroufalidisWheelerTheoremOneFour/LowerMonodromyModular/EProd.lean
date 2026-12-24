/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerMonodromyModular.ThetaRatioT

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `e_prod`

The monodromy matrix for `|q| > 1`, as a quotient of theta functions, and its modular law.

Archimedean step: T3 `e_prod`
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

/-- the constants in the rows of the monodromy matrix for `|q| > 1` -/
noncomputable def monodromyDiag (l : Fin (n + 1)) (p : Param n) (τ : ℂ) : ℂ :=
  (∏ k, if k = l then 1 else thetaRatio (p.1 k - p.1 l) (p.1 k) τ) * ∏ k, thetaRatio (p.2 k) (p.2 k - p.1 l) τ

/-- the constants in its columns -/
noncomputable def monodromyCoef (j : Fin n) (p : Param n) (τ : ℂ) : ℂ :=
  (∏ k, thetaRatio (p.2 j - p.1 k) (p.1 k) τ) * ∏ k, if k = j then 1 else thetaRatio (p.2 k) (p.2 j - p.2 k) τ

/-- **The monodromy matrix for `|q| > 1`**, `V⁻¹U` at `(z, p, -τ)` -/
noncomputable def lowerMonodromy (l j : Fin (n + 1)) (z : ℂ) (p : Param n) (τ : ℂ) : ℂ :=
  (monodromyDiag l p τ)⁻¹ * thetaRatio (z + p.1 l) z τ * Fin.cases (thetaRatio (z + formShift p - p.1 l) (z + formShift p) τ) (fun j =>
    -(halfTheta (p.2 j) τ / qPochInf (e τ) (e τ) ^ 3) * thetaRatio (p.1 l) (p.2 j - p.1 l) τ * monodromyCoef j p τ * thetaRatio z (z + p.2 j) τ * thetaRatio (z + formShift p + p.2 j - p.1 l) (z + formShift p) τ) j

theorem e_prod {κ : Type*} (s : Finset κ) (f : κ → ℂ) : ∏ k ∈ s, e (f k) = e (∑ k ∈ s, f k) := by
  induction s using Finset.cons_induction with
  | empty => simp [QOU.QCalculus.GaroufalidisWheelerSlash.e]
  | cons a s ha ih => rw [Finset.prod_cons, Finset.sum_cons, ih, e_add]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
