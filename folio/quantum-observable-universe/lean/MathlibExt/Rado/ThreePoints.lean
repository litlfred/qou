/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.ByContra
import Mathlib.Tactic.Push

/-!
# Three points and two given ones

The steps of `QOU.Transcendental.MathlibExt.Rado.RSCover` that use no analysis.
-/

namespace MathlibExt.Rado

variable {X : Type*}

/-- Of three distinct points, one differs from two given points. -/
theorem exists_ne_ne {a : Fin 3 → X} (ha : Function.Injective a) (u v : X) :
    ∃ j, a j ≠ u ∧ a j ≠ v := by
  by_contra! h
  have h01 : a 0 ≠ a 1 := ha.ne (by decide)
  have h02 : a 0 ≠ a 2 := ha.ne (by decide)
  have h12 : a 1 ≠ a 2 := ha.ne (by decide)
  by_cases h0 : a 0 = u
  · exact h12 ((h 1 (h0 ▸ h01.symm)).trans (h 2 (h0 ▸ h02.symm)).symm)
  by_cases h1 : a 1 = u
  · exact h02 ((h 0 h0).trans (h 2 (h1 ▸ h12.symm)).symm)
  · exact h01 ((h 0 h0).trans (h 1 h1).symm)

end MathlibExt.Rado
