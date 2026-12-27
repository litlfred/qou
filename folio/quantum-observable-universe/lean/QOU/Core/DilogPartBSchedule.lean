import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The Faddeev schedule `q_m = 1 + 1/(m+1)` and its window widths

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.DilogPartBAEAssembly`**
(per-theorem transcendental strangler, bean `qou-tnz8`). Names, namespace and statements
are kept, and that module imports this one, so importers are unchanged.

`q_m − 1 = 1/(m+1)` and `ε_m = (q_m − 1)²` are identities of rational functions of `m`,
and `1 < q_m ≤ 2` is ordered-field arithmetic; the limits `q_m → 1⁺` and the summability of
`ε_m` stay in the Transcendental module.

-- Ref: [leitner2026] bean qou-tnz8
-/

namespace QOU.Archimedean

/-- The canonical Faddeev schedule modulus `q_m := 1 + 1/(m+1) → 1⁺`. -/
noncomputable def qSeqBC (m : ℕ) : ℝ := 1 + 1 / ((m : ℝ) + 1)

/-- The canonical resonance-window widths `ε_m := 1/(m+1)² = (q_m − 1)²` (summable). -/
noncomputable def epsBC (m : ℕ) : ℝ := 1 / ((m : ℝ) + 1) ^ 2

theorem qSeqBC_sub_one (m : ℕ) : qSeqBC m - 1 = 1 / ((m : ℝ) + 1) := by
  unfold qSeqBC; ring

theorem qSeqBC_sub_one_pos (m : ℕ) : 0 < qSeqBC m - 1 := by
  rw [qSeqBC_sub_one]; positivity


theorem one_lt_qSeqBC (m : ℕ) : 1 < qSeqBC m := by
  have := qSeqBC_sub_one_pos m; linarith


theorem qSeqBC_le_two (m : ℕ) : qSeqBC m ≤ 2 := by
  have h : 1 / ((m : ℝ) + 1) ≤ 1 := by
    rw [div_le_one (by positivity)]
    have : (0 : ℝ) ≤ (m : ℝ) := Nat.cast_nonneg m
    linarith
  unfold qSeqBC; linarith


theorem epsBC_eq_sq (m : ℕ) : epsBC m = (qSeqBC m - 1) ^ 2 := by
  rw [qSeqBC_sub_one]; unfold epsBC; rw [div_pow, one_pow]

theorem epsBC_pos (m : ℕ) : 0 < epsBC m := by unfold epsBC; positivity

end QOU.Archimedean
