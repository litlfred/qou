import Mathlib.Data.Nat.Basic
import Mathlib.Tactic

/-!
# `def:averaging-resonance-rule` — the averaging rung

The averaging rung of a typed-B₃ canonical braid is `kRes n w = n / 2 + w`,
with `n` the strand count and `w` the wrap indicator of the braid (0 or 1).
The wrap indicator is a property of the braid, not of `n`: the proton and
tritium both have `n = 9`, with `w = 1` and `w = 0`.

This file defines `kRes` and evaluates it at the three recipes used in the
paper. It proves nothing about why this rung would be singled out by the
averaged crossing; that reading is `rem:averaging-resonance-rule-heuristics`
and is not formalised.
-/

namespace QOU.BraidKnot.AveragingResonanceRule

/-- The averaging rung: `kRes n w = n / 2 + w`. -/
def kRes (n : ℕ) (w : ℕ) : ℕ := n / 2 + w

/-- The rung-selection identity, definitionally. -/
theorem kRes_def (n w : ℕ) : kRes n w = n / 2 + w := rfl

/-- **Proton recipe.** For `n_total = 9` with wrap indicator `w = 1`,
    `kRes 9 1 = 5`. -/
theorem kRes_proton_recipe : kRes 9 1 = 5 := by decide

/-- **Deuteron recipe.** For `n_total = 6`, no wrap, the
    rung is `kRes 6 0 = 3`. -/
theorem kRes_deuteron_recipe : kRes 6 0 = 3 := by decide

/-- **Tritium / ³He recipe.** For `n_total = 9`, no wrap, the
    rung is `kRes 9 0 = 4`. -/
theorem kRes_tritium_recipe : kRes 9 0 = 4 := by decide

end QOU.BraidKnot.AveragingResonanceRule
