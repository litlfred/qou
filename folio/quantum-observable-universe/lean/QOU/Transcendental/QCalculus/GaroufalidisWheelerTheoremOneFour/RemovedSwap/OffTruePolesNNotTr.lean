/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovedUpper.UpperIntegralNEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `OffTruePolesN.not_tr`

The state integral times this product, on both half planes.

Archimedean step: T3 `OffTruePolesN.not_tr`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem OffTruePolesN.not_tr {N : ℕ} {p : StateParam ι} (h : OffTruePolesN N p) (k : PlaneIdx ι) (hk : planeMap k p = planeConst k) : ¬ TruePoleN N k := fun ht => by
  rw [planeMap_eq_iff] at hk
  rcases k with ⟨⟨q⟩ | _ | _, m, n⟩ | ⟨⟨i, j⟩, m, n⟩
  · exact ht
  · obtain ⟨h1, h2, h3⟩ := ht
    obtain ⟨m', rfl⟩ : ∃ k : ℕ, m = -k := ⟨m.natAbs, by omega⟩
    obtain ⟨n', rfl⟩ : ∃ k : ℕ, n = -k := ⟨n.natAbs, by omega⟩
    have := h.z m' n' (by simp only [linForm, planeForm, planeM, planeN, coordZ_apply] at hk; rw [hk]; push_cast; ring)
    omega
  · obtain ⟨h1, h2, h3⟩ := ht
    obtain ⟨m', rfl⟩ := Int.eq_ofNat_of_zero_le h1
    obtain ⟨n', rfl⟩ := Int.eq_ofNat_of_zero_le h2
    have := h.w m' n' (by simpa [linForm, planeForm, planeM, planeN, secondArg] using hk)
    omega
  · refine h.ab i j ⟨m, n, ?_⟩
    simp only [linForm, planeForm, planeM, planeN, ContinuousLinearMap.sub_apply, coordB_apply, coordA_apply] at hk; push_cast at hk
    linear_combination -hk

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
