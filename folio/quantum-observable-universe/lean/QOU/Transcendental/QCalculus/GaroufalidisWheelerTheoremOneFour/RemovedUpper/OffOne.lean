/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleRemoval.ExtSecond

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `off_one`

The state integral times this product, over the upper half plane.

Archimedean step: T3 `off_one`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- the other forms at a point on one hyperplane only -/
theorem off_one {x : StateParam ι} {k : PlaneIdx ι} (h : ∀ k', planeMap k' x = planeConst k' → k' = k) (hk : ∀ q, planeForm k ≠ .inl (.inl q)) (hk' : ∀ q, planeForm k ≠ .inr q) :
    GenericLower x.1.2.2 x.2 ∧ ∀ i j, ¬ LatCone x.2 (-(polePoint x.1.2.2 x.2 j + x.1.2.1 i)) := by
  have key : ∀ k' : PlaneIdx ι, planeForm k ≠ planeForm k' → linForm (planeForm k') x.1 ≠ planeM k' + planeN k' * x.2 := fun k' hne hk => hne (by rw [h k' ((planeMap_eq_iff k' x).2 hk)])
  refine ⟨fun i j hij m n hmn => ?_, fun i j => ?_⟩
  · rcases lt_or_gt_of_ne hij with h1 | h1
    · exact key (.inl (.inl ⟨(i, j), h1⟩, m, n)) (hk _) (by simpa [linForm, planeForm, planeM, planeN] using hmn)
    · refine key (.inl (.inl ⟨(j, i), h1⟩, -m, -n)) (hk _) ?_
      simp only [linForm, planeForm, planeM, planeN, ContinuousLinearMap.sub_apply, coordB_apply]; push_cast; linear_combination -hmn
  · rintro ⟨m, n, hmn⟩
    refine key (.inr ((i, j), m, n)) (hk' _) ?_
    simp only [linForm, planeForm, planeM, planeN, ContinuousLinearMap.sub_apply, coordB_apply, coordA_apply]; push_cast
    unfold polePoint at hmn; linear_combination -hmn

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
