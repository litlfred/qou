import QOU.Transcendental.Zeta.ZeroSymmetry.RePosOfNontrivialZero
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.NumberTheory.LSeries.Nonvanishing

/-!
# `ZeroSymmetry`, step 3 of 5: `nontrivialZero_in_strip`

Split from `QOU.Transcendental.Zeta.ZeroSymmetry` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ZeroSymmetry.lean`, which holds step 1.

Archimedean step: T1 nontrivialZero_in_strip
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta
open Complex Real

/-- **The critical strip.** Every non-trivial zero has `0 < Re s < 1`. -/
theorem nontrivialZero_in_strip {s : ℂ} (h : IsNontrivialZero s) :
    0 < s.re ∧ s.re < 1 :=
  ⟨re_pos_of_nontrivialZero h, re_lt_one_of_zero h.1⟩

end QOU.Transcendental.Zeta
