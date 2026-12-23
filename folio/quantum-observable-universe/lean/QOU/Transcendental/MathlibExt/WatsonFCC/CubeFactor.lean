/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# `cube_factor`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `cube_factor`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open Real

/-- The cube root of unity `(−1 + i√3)/2`. -/
noncomputable def rootPlus : ℂ := ⟨-1 / 2, √3 / 2⟩
noncomputable def rootMinus : ℂ := ⟨-1 / 2, -(√3 / 2)⟩

/-- The cube roots of unity factor `z³ − 1`. -/
theorem cube_factor (z : ℂ) : z ^ 3 - 1 = (z - 1) * ((z - rootPlus) * (z - rootMinus)) := by
  have h3 : √3 * √3 = 3 := mul_self_sqrt (by norm_num)
  have hs : rootPlus + rootMinus = -1 := by apply Complex.ext <;> norm_num [rootPlus, rootMinus]
  have hp : rootPlus * rootMinus = 1 := by
    apply Complex.ext <;> simp [rootPlus, rootMinus] <;> nlinarith [h3]
  linear_combination (z - 1) * z * hs - (z - 1) * hp

end MathlibExt.WatsonFCC
