import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.LobNeg

/-!
# `BlochWignerLobachevsky`, step 13 of 16: `Lob_zero`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T1 Lob_zero
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- `Λ(0) = 0`. -/
@[simp] theorem Lob_zero : Lob 0 = 0 := by
  unfold Lob; rw [mul_zero, Cl_2_zero]; norm_num

end BlochWignerLobachevsky
