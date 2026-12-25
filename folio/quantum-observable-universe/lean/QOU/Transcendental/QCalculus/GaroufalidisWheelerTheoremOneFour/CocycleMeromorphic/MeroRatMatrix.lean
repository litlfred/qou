/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleMeromorphic.MeroE

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `mero_ratMatrix`

The continued cocycle of `S` is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `mero_ratMatrix`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem mero_ratMatrix (p : Param n) (τ : ℂ) {d : ℂ} (hd : d ≠ 0) (x : ℂ) (i j : Fin (n + 1)) : MeromorphicAt (fun y => entry (Ring.inverse (ratMatrix (y / d) p τ)) i j) x := by
  refine mero_inv (M := fun y => ratMatrix (y / d) p τ) (fun i l => ?_) i j
  simp only [ratMatrix, prodMatrix, entry_ofEntries]
  refine mero_ratValue _ _ _ (t := fun y => (e τ ^ (l : ℕ))⁻¹ * e (y / d)) ((MeromorphicAt.const _ x).mul ?_) _
  simpa using (mero_e 0 d x hd).meromorphicAt

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
