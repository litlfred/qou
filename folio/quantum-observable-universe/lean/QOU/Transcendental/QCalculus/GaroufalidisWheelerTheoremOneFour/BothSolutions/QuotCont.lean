/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothSolutions.CocVLow

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `quot_cont`

One function extends the cocycles of `U` and `V` on both half planes, each on its own domain.

Archimedean step: T3 `quot_cont`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero cocycle cutPlane latticeTranslates jfac actT monodromyLawAt_iff)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b U gSol ULocus VLocus InLattice Resonant kappaU kappaV img Mexp Mexp_modular)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (numerator_ne_zero)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta)

open scoped MatrixGroups

variable {n : ℕ}

/-- quotients of matrices with continuous entries -/
theorem quot_cont {A B : ℂ → Fin (n + 1) → Fin (n + 1) → ℂ} {z : ℂ} (integrand : ∀ i j, AnalyticAt ℂ (fun y => A y i j) z) (hB : ∀ i j, AnalyticAt ℂ (fun y => B y i j) z)
    (hu : IsUnit (ofEntries (B z))) (i j : Fin (n + 1)) : ContinuousAt (fun y => entry (ofEntries (A y) * Ring.inverse (ofEntries (B y))) i j) z :=
  (ana_mul (M := fun y => ofEntries (A y)) (N := fun y => Ring.inverse (ofEntries (B y))) (fun i j => by simp only [entry_ofEntries]; exact MultiAnalytic.of_analyticAt (integrand i j))
    (ana_inv (M := fun y => ofEntries (B y)) (fun i j => by simp only [entry_ofEntries]; exact MultiAnalytic.of_analyticAt (hB i j)) hu) i j).continuousAt

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
