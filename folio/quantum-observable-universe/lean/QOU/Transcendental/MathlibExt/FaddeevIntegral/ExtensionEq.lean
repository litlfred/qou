/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ShiftLeftEq

/-!
# The extension from any number of steps with no vanishing factor

Archimedean step: T3 `extension_eq`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- The extension from any number of steps with no vanishing factor. -/
theorem extension_eq (hb : 0 < b.re) {m : ℕ} (h : 0 < (w + m * b).re)
    (hne : ∀ j < m, 1 - expMul b (w + j * b) ≠ 0) : extension b w = shiftLeft m b w := by
  classical
  unfold extension; rw [dif_pos ⟨m, h⟩]
  exact (shiftLeft_eq hb (Nat.find_min' _ h) (Nat.find_spec (⟨m, h⟩ : ∃ m : ℕ, 0 < (w + m * b).re)) hne).symm

end Complex.Faddeev
