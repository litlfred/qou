import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.LobPiDivTwo

/-!
# `BlochWignerLobachevsky`, step 15 of 16: `Lob_pi`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T1 Lob_pi
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- `Λ(π) = 0`, since `Cl₂(2π) = 0`. Together with `Lob_zero` this is what makes
`D` vanish on degenerate (real-shape) tetrahedra. -/
@[simp] theorem Lob_pi : Lob Real.pi = 0 := by
  unfold Lob
  rw [Cl_2_two_pi]
  norm_num

end BlochWignerLobachevsky
