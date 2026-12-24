/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Core.CutApplyOrder

/-!
# QOU.Core.CutLeOrder — the non-strict order on cuts

`CutBelow` (`QOU.Core.CutApplyOrder`) is the strict separation order. A real inequality
`x ≤ y` between points of cuts is its non-strict companion: every lower probe of `c` is
below every upper probe of `d`. Shared by the log/trig cut and the Clausen slope cut, so
there is one order relation, not one per consumer.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.CutLeOrder

open QOU.Core.LawvereCut QOU.Core.CutApplyOrder

/-- `c ≤ d` on cuts: each lower probe of `c` lies below each upper probe of `d`. -/
def CutLe (c d : Cut ℚ) : Prop := ∀ q r : ℚ, c.lower q → d.upper r → q ≤ r

theorem CutLe.refl (c : Cut ℚ) : CutLe c c := fun q r hq hr => c.ev q r hq hr

theorem CutLe.of_below {c d : Cut ℚ} (h : CutBelow c d) : CutLe d c → False := by
  intro hdc
  obtain ⟨q, r, hq, hr, hlt⟩ := h
  have := hdc r q hr hq
  exact absurd hlt (not_lt.mpr this)

end QOU.Core.CutLeOrder
