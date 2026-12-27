/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FundamentalSolutions.LowerMonodromyAdd

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerMonodromy_sub`

`U = V M` for the continued `U`, for `|q| < 1` and for `|q| > 1`.

Archimedean step: T3 `lowerMonodromy_sub`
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

theorem lowerMonodromy_sub (h : 0 < σ.im) (l j : Fin (n + 1)) (z : ℂ) (p : Param n) (k : ℕ) : lowerMonodromy l j (z - k * σ) p σ = lowerMonodromy l j z p σ := by
  induction k with
  | zero => simp
  | succ k ih => rw [← ih, ← lowerMonodromy_add h l j (z - ((k + 1 : ℕ) : ℂ) * σ)]; congr 1; push_cast; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
