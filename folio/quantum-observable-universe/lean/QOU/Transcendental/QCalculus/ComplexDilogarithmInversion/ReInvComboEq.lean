import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.ReInvComboOfReal

/-!
# `ComplexDilogarithmInversion`, step 8 of 11: `re_invCombo_eq`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmInversion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 re_invCombo_eq
-/

namespace QOU.MathlibExt

open Complex Filter Topology

/-- **`Re (invCombo w) = −π²/6` on an open neighbourhood of the cut.**

The two clauses tile a full neighbourhood of any real `x > 1`: nearby points are
either off the real axis — where `invCombo_eq` applies — or real with real part
above `1`, where `re_invCombo_ofReal` does. That is what makes the continuity
below **two-sided** rather than one-sided; Route 37 G8 measures that the
transport needs both sides, `x·y` reaching `w₀` from below and `y/x` from above. -/
theorem re_invCombo_eq {w : ℂ} (hw : w.im ≠ 0 ∨ 1 < w.re) :
    (invCombo w).re = -(Real.pi ^ 2 / 6) := by
  by_cases him : w.im = 0
  · have h1 : 1 < w.re := hw.resolve_left (by simpa using him)
    have hw' : w = ((w.re : ℝ) : ℂ) := by
      apply Complex.ext <;> simp [him]
    rw [hw']
    exact re_invCombo_ofReal h1.le
  · rw [invCombo_eq (mem_invDomain_iff.2 (Or.inr him)), Complex.neg_re, Complex.ofReal_re]

end QOU.MathlibExt
