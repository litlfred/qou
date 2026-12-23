/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.FineSample
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# Fine samples exist

`exists_isFineSample`: for every `h > 0` the equally spaced times `i / (m + 1)`, with `m ≥ 2` and
`1 / (m + 1) ≤ h`, form a fine sample. `IsFineSample.mono`: a sample fine for `h` is fine for any
larger bound.

Archimedean step: T3 exists_isFineSample

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

/-- A sample fine for `h` is fine for every `h' ≥ h`. -/
lemma IsFineSample.of_le {n : ℕ} {σ : Fin (n + 1) → ℝ} {h h' : ℝ} (hS : IsFineSample σ h)
    (hle : h ≤ h') : IsFineSample σ h' :=
  ⟨hS.mono, fun i hi => (hS.gap i hi).trans hle, hS.wrap_lt, hS.wrap.trans hle⟩

/-- **Fine samples exist**: equally spaced times. -/
theorem exists_isFineSample {h : ℝ} (hh : 0 < h) :
    ∃ (m : ℕ) (_ : 2 ≤ m) (σ : Fin (m + 1) → ℝ), IsFineSample σ h := by
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / h)
  set m := max N 2
  have hm : (N : ℝ) ≤ m := by exact_mod_cast le_max_left N 2
  have hpos : (0 : ℝ) < m + 1 := by positivity
  have hstep : 1 / ((m : ℝ) + 1) ≤ h := by
    rw [div_le_iff₀ hpos]
    have := (div_lt_iff₀ hh).mp hN
    nlinarith
  refine ⟨m, le_max_right N 2, fun i => (i : ℝ) / (m + 1), ⟨?_, ?_, ?_, ?_⟩⟩
  · intro i j hij
    exact div_lt_div_of_pos_right (by exact_mod_cast hij) hpos
  · intro i hi
    have hv := Fin.val_add_one_of_lt (lt_of_le_of_ne (Fin.le_last i) hi)
    simp only [hv, Nat.cast_add, Nat.cast_one]
    rw [← sub_div, add_sub_cancel_left]; exact hstep
  · simp only [Fin.val_last, Fin.val_zero, Nat.cast_zero, zero_div, zero_add]
    rw [div_lt_one hpos]; linarith
  · simp only [Fin.val_last, Fin.val_zero, Nat.cast_zero, zero_div, zero_add]
    rw [show (1 : ℝ) - m / (m + 1) = 1 / (m + 1) by field_simp; ring]
    exact hstep

end QOU.MathlibExt.PL
