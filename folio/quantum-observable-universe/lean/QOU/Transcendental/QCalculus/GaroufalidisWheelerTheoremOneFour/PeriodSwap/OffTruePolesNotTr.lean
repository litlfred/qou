/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.UpperContinuation.UpperIntegralEqLineIntegral
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CrossingPropagation.CrossesOfPreconnected

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `OffTruePoles.not_tr`

Exchange of the periods, and the continuation to the lower half plane.

Archimedean step: T3 `OffTruePoles.not_tr`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- the state integral continued over the upper and the lower half plane -/
noncomputable def splitIntegral (x : LineParam ι) (τ : ℂ) : ℂ := if 0 < τ.im then upperIntegral (x, τ) else τ * upperIntegral (swapPeriods (x, τ))

theorem OffTruePoles.not_tr {p : StateParam ι} (h : OffTruePoles p) (k : PlaneIdx ι) (hk : planeMap k p = planeConst k) : ¬ TruePole k := fun ht => by
  rw [planeMap_eq_iff] at hk
  rcases k with ⟨⟨q⟩ | _ | _, m, n⟩ | ⟨⟨i, j⟩, m, n⟩
  · exact ht
  · obtain ⟨h1, h2⟩ := ht
    obtain ⟨m', rfl⟩ : ∃ k : ℕ, m = -k := ⟨m.natAbs, by omega⟩
    obtain ⟨n', rfl⟩ : ∃ k : ℕ, n = -k := ⟨n.natAbs, by omega⟩
    refine h.z ⟨m', n', ?_⟩
    simp only [linForm, planeForm, planeM, planeN, coordZ_apply] at hk; rw [hk]; push_cast; ring
  · obtain ⟨h1, h2⟩ := ht
    obtain ⟨m', rfl⟩ := Int.eq_ofNat_of_zero_le h1
    obtain ⟨n', rfl⟩ := Int.eq_ofNat_of_zero_le h2
    refine h.w ⟨m', n', ?_⟩
    simpa [linForm, planeForm, planeM, planeN] using hk
  · refine h.ab i j ⟨m, n, ?_⟩
    simp only [linForm, planeForm, planeM, planeN, ContinuousLinearMap.sub_apply, coordB_apply, coordA_apply] at hk; push_cast at hk
    linear_combination -hk

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
