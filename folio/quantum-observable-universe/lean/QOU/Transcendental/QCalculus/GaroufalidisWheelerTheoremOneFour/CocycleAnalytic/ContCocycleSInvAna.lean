/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleAnalytic.ContCocycleSAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contCocycleSInv_ana`

The continued cocycle of `S` is analytic at regular points, for `τ` off the negative real axis.

Archimedean step: T3 `contCocycleSInv_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

/-- The inverse of the cocycle of `S`, continued. -/
theorem contCocycleSInv_ana {x : PointSpace n} (h : x.2.2 ∈ slitPlane) (hr : RegularStrip x.1 x.2.1 x.2.2) (i j : Fin (n + 1)) : MultiAnalytic (fun x : PointSpace n => entry (contCocycleSInv x.1 x.2.1 x.2.2) i j) x := by
  have hτ := slitPlane_ne_zero h
  refine ana_mul (M := fun x : PointSpace n => ofEntries fun i l : Fin (n + 1) => invScalar (x.1 + (l : ℕ) + (i : ℕ) * x.2.2) x.2.1 x.2.2) (fun i l => ?_)
    (fun i l => (ana_ratMatrix (x := invertPoint x) (hr.sw hτ) i l).comp (φ := invertPoint) (an_invertPoint hτ) rfl) i j
  simp only [entry_ofEntries]
  refine (ana_invScalar (x := (x.1 + (l : ℕ) + (i : ℕ) * x.2.2, x.2.1, x.2.2)) h ?_).comp (φ := fun x : PointSpace n => (x.1 + (l : ℕ) + (i : ℕ) * x.2.2, x.2.1, x.2.2)) ?_ rfl
  · have := hr.shift (l : ℕ) (i : ℕ); convert this using 1
  · exact (((an_z x).add analyticAt_const).add (analyticAt_const.mul (an_t x))).prod analyticAt_snd

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
