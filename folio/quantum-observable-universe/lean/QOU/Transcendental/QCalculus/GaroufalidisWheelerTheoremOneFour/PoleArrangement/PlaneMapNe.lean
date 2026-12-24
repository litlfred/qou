/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleArrangement.Arr

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `planeMap_ne`

The hyperplanes on which the residue series may be singular.

Archimedean step: T3 `planeMap_ne`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem planeMap_ne [Nonempty ι] (k : PlaneIdx ι) : planeMap k ≠ 0 := fun h0 => by
  rcases k with k | ⟨⟨i, j⟩, k⟩
  · by_cases h : TruePole (.inl k)
    · have h1 : ∀ v, linForm (.inl k.1) v = 0 := fun v => by
        have := DFunLike.congr_fun h0 (v, 0)
        rw [planeMap_apply] at this; simpa [planeForm] using this
      rcases k with ⟨⟨⟨i, j⟩, hij⟩ | _ | _, k⟩
      · exact h
      · have := h1 (1, 0, 0); simp [linForm] at this
      · have := h1 (1, 0, 0); simp [linForm] at this
    · exact arr.ne _ h h0
  · have := DFunLike.congr_fun h0 ((0, Pi.single i 1, 0), 0)
    rw [planeMap_apply] at this; simp [planeForm, linForm] at this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
