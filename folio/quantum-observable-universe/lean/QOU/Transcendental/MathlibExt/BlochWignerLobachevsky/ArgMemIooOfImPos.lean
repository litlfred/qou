import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.LobPi
import QOU.Core.FiveTwoSaddleCubic

/-!
# `BlochWignerLobachevsky`, step 1 of 3: `arg_mem_Ioo_of_im_pos`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 arg_mem_Ioo_of_im_pos
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- For `Im w > 0` the argument lies in the **open** interval `(0, π)`. -/
theorem arg_mem_Ioo_of_im_pos (w : ℂ) (hw : 0 < w.im) :
    0 < w.arg ∧ w.arg < Real.pi := by
  constructor
  · rcases lt_or_eq_of_le (Complex.arg_nonneg_iff.mpr hw.le) with h | h
    · exact h
    · exfalso
      have := Complex.arg_eq_zero_iff.mp h.symm
      exact absurd this.2 (ne_of_gt hw)
  · rcases lt_or_eq_of_le (Complex.arg_le_pi w) with h | h
    · exact h
    · exfalso
      have := Complex.arg_eq_pi_iff.mp h
      exact absurd this.2 (ne_of_gt hw)
end BlochWignerLobachevsky
