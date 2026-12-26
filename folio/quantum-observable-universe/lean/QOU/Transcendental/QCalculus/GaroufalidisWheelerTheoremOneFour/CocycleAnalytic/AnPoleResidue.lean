/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleAnalytic.AnalyticAtResPh

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_poleResidue`

The continued cocycle of `S` is analytic at regular points, for `τ` off the negative real axis.

Archimedean step: T3 `an_poleResidue`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

/-- the first residue prefactor: analytic, without zeros -/
theorem an_poleResidue {x : PointSpace n} (h : x.2.2 ∈ slitPlane) (hp : OffResonant x.2.1 x.2.2) :
    MultiAnalytic (fun x : PointSpace n => poleResidue x.1 (shiftA x.2.1) (shiftB x.2.2 x.2.1) x.2.2 0) x ∧ poleResidue x.1 (shiftA x.2.1) (shiftB x.2.2 x.2.1) x.2.2 0 ≠ 0 := by
  have hτ := slitPlane_ne_zero h
  have hy : AnalyticAt ℂ (fun x : PointSpace n => polePoint (shiftB x.2.2 x.2.1) x.2.2 0) x := (analyticAt_const.add (an_t x)).sub (an_shiftB 0 x)
  have c1 : ∀ i, ¬ LatCone x.2.2 (-(polePoint (shiftB x.2.2 x.2.1) x.2.2 0 + shiftA x.2.1 i)) := fun i ⟨m, k, hk⟩ =>
    hp.ab i 0 (-m - 1) (-k - 1) (by unfold polePoint at hk; push_cast; linear_combination -hk)
  have c2 : ∀ i, ¬ LatCone x.2.2 (-(1 + x.2.2 - (polePoint (shiftB x.2.2 x.2.1) x.2.2 0 + shiftA x.2.1 i))) := fun i ⟨m, k, hk⟩ =>
    hp.ab i 0 m k (by unfold polePoint at hk; push_cast; linear_combination hk)
  have d1 : ∀ i, i ≠ 0 → ¬ LatCone x.2.2 (-(polePoint (shiftB x.2.2 x.2.1) x.2.2 0 + shiftB x.2.2 x.2.1 i)) := fun i hi ⟨m, k, hk⟩ =>
    hp.bb i 0 hi (-m - 1) (-k - 1) (by unfold polePoint at hk; push_cast; linear_combination -hk)
  have d2 : ∀ i, i ≠ 0 → ¬ LatCone x.2.2 (-(1 + x.2.2 - (polePoint (shiftB x.2.2 x.2.1) x.2.2 0 + shiftB x.2.2 x.2.1 i))) := fun i hi ⟨m, k, hk⟩ =>
    hp.bb i 0 hi m k (by unfold polePoint at hk; push_cast; linear_combination hk)
  constructor
  · unfold poleResidue
    refine ((MultiAnalytic.mul (MultiAnalytic.prod _ fun i _ => ?_) (MultiAnalytic.prod _ fun i hi => ?_)).mul ?_).mul ?_
    · exact .of_analyticAt (AnalyticAt.comp_of_eq (analyticAt_faddeevPhi h (c1 i)) (f := fun x : PointSpace n => ((polePoint (shiftB x.2.2 x.2.1) x.2.2 0 + shiftA x.2.1 i, x.2.2) : ℂ × ℂ))
        ((hy.add (an_shiftA i x)).prod (an_t x)) rfl)
    · exact .of_analyticAt (AnalyticAt.comp_of_eq (analyticAt_faddeevRecip h (d2 i (Finset.ne_of_mem_erase hi)))
        (f := fun x : PointSpace n => ((polePoint (shiftB x.2.2 x.2.1) x.2.2 0 + shiftB x.2.2 x.2.1 i, x.2.2) : ℂ × ℂ)) ((hy.add (an_shiftB i x)).prod (an_t x)) rfl)
    · exact .of_analyticAt ((analyticAt_e _).comp ((hy.mul (an_z x)).div (an_t x) hτ))
    · exact .of_analyticAt (AnalyticAt.comp_of_eq (analyticAt_resPh h) (f := fun x : PointSpace n => x.2.2) (an_t x) rfl)
  · unfold poleResidue
    refine mul_ne_zero (mul_ne_zero (mul_ne_zero (Finset.prod_ne_zero_iff.2 fun i _ => faddeevPhi_ne_zero h (c1 i) (c2 i)) (Finset.prod_ne_zero_iff.2 fun i hi => ?_)) (e_ne_zero _)) (resPh_ne h)
    have hi := Finset.ne_of_mem_erase hi
    rw [← inv_faddeevPhi h (d1 i hi) (d2 i hi)]
    exact inv_ne_zero (faddeevPhi_ne_zero h (d1 i hi) (d2 i hi))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
