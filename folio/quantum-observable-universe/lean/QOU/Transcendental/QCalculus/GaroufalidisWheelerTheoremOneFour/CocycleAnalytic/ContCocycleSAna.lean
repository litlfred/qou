/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleAnalytic.AnaCocycleScalar

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contCocycleS_ana`

The continued cocycle of `S` is analytic at regular points, for `τ` off the negative real axis.

Archimedean step: T3 `contCocycleS_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

/-- **The cocycle of `S`, continued**: analytic at every regular point with `τ` in the slit plane. -/
theorem contCocycleS_ana {x : PointSpace n} (h : x.2.2 ∈ slitPlane) (hr : RegularStrip x.1 x.2.1 x.2.2) (i j : Fin (n + 1)) : MultiAnalytic (fun x : PointSpace n => entry (contCocycleS x.1 x.2.1 x.2.2) i j) x := by
  refine ana_mul (M := fun x : PointSpace n => ofEntries fun i l : Fin (n + 1) => cocycleScalar (x.1 - (i : ℕ) - (l : ℕ) * x.2.2) x.2.1 x.2.2) (fun i l => ?_) (fun i l => ana_ratMatrix hr i l) i j
  simp only [entry_ofEntries]
  refine (ana_cocycleScalar (x := (x.1 - (i : ℕ) - (l : ℕ) * x.2.2, x.2.1, x.2.2)) h ?_).comp (φ := fun x : PointSpace n => (x.1 - (i : ℕ) - (l : ℕ) * x.2.2, x.2.1, x.2.2)) ?_ rfl
  · have := hr.shift (-(i : ℕ)) (-(l : ℕ)); convert this using 1; push_cast; ring
  · exact (((an_z x).sub analyticAt_const).sub (analyticAt_const.mul (an_t x))).prod analyticAt_snd

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
