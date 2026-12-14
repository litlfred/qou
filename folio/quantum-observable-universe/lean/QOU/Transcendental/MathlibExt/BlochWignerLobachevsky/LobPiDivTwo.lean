import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.LobZero

/-!
# `BlochWignerLobachevsky`, step 14 of 16: `Lob_pi_div_two`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T1 Lob_pi_div_two
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- `Λ(π/2) = 0`, since `Cl₂(π) = 0`. -/
@[simp] theorem Lob_pi_div_two : Lob (Real.pi / 2) = 0 := by
  unfold Lob
  rw [show 2 * (Real.pi / 2) = Real.pi by ring, Cl_2_pi]
  norm_num

end BlochWignerLobachevsky
