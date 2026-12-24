/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSumAnalytic.LineIntegralEqLattice

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `linForm_ne`

Base points on which the state integral and the residue series agree.

Archimedean step: T3 `linForm_ne`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem linForm_ne [Nonempty ι] (f : LinForm ι) : linForm f ≠ 0 := fun h0 => by
  rcases f with (⟨⟨i, j⟩, hij⟩ | _ | _) | ⟨i, j⟩
  · have := DFunLike.congr_fun h0 (0, 0, Pi.single i 1); simp only at hij; simp [linForm, hij.ne'] at this
  · have := DFunLike.congr_fun h0 (1, 0, 0); simp [linForm] at this
  · have := DFunLike.congr_fun h0 (1, 0, 0); simp [linForm] at this
  · have := DFunLike.congr_fun h0 (0, Pi.single i 1, 0); simp [linForm] at this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
