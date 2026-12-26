/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleArrangement.PlaneMapNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `off_bad`

The residue series is analytic off the hyperplanes.

Archimedean step: T3 `off_bad`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- series parameters in `q` -/
noncomputable def seriesTau (p : StateParam ι) (j : ι) : SeriesParam ι :=
  (e p.1.1, fun i => e (polePoint p.1.2.2 p.2 j + p.1.2.1 i), fun i => e (polePoint p.1.2.2 p.2 j + p.1.2.2 i), e p.2)

/-- series parameters in the dual `q` -/
noncomputable def seriesOne (p : StateParam ι) (j : ι) : SeriesParam ι :=
  (e ((p.1.1 + ∑ i, (p.1.2.1 i - p.1.2.2 i)) / p.2), fun i => e (-((polePoint p.1.2.2 p.2 j + p.1.2.1 i) / p.2)),
    fun i => e (-((polePoint p.1.2.2 p.2 j + p.1.2.2 i) / p.2)), e (-1 / p.2))

/-- the continued residue series -/
noncomputable def residueSum (p : StateParam ι) : ℂ := ∑ j, poleResidue p.1.1 p.1.2.1 p.1.2.2 p.2 j * (qhCont (seriesTau p j) * qhCont (seriesOne p j))

/-- what it means to be off all the hyperplanes -/
theorem off_bad {p : StateParam ι} (h : p ∉ planeUnion planeMap planeConst) : GenericLower p.1.2.2 p.2 ∧ (∀ m n : ℤ, p.1.1 ≠ m + n * p.2) ∧
    (∀ m n : ℤ, p.1.1 + ∑ i, (p.1.2.1 i - p.1.2.2 i) ≠ m + n * p.2) ∧
    ∀ i j, ¬ LatCone p.2 (-(polePoint p.1.2.2 p.2 j + p.1.2.1 i)) := by
  have key : ∀ k : PlaneIdx ι, linForm (planeForm k) p.1 ≠ planeM k + planeN k * p.2 := fun k hk => h ⟨k, (planeMap_eq_iff k p).2 hk⟩
  refine ⟨fun i j hij m n hmn => ?_, fun m n hmn => ?_, fun m n hmn => ?_, fun i j => ?_⟩
  · rcases lt_or_gt_of_ne hij with h1 | h1
    · exact key (.inl (.inl ⟨(i, j), h1⟩, m, n)) (by simpa [linForm, planeForm, planeM, planeN] using hmn)
    · refine key (.inl (.inl ⟨(j, i), h1⟩, -m, -n)) ?_
      simp only [linForm, planeForm, planeM, planeN, ContinuousLinearMap.sub_apply, coordB_apply]; push_cast; linear_combination -hmn
  · exact key (.inl (.inr false, m, n)) (by simpa [linForm, planeForm, planeM, planeN] using hmn)
  · exact key (.inl (.inr true, m, n)) (by simpa [linForm, planeForm, planeM, planeN] using hmn)
  · rintro ⟨m, n, hmn⟩
    refine key (.inr ((i, j), m, n)) ?_
    simp only [linForm, planeForm, planeM, planeN, ContinuousLinearMap.sub_apply, coordB_apply, coordA_apply]; push_cast
    unfold polePoint at hmn; linear_combination -hmn

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
