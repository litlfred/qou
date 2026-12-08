import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.Cl2TwoPiDivThree

/-!
# `BlochWignerLobachevsky`, step 11 of 16: `three_Lob_pi_div_three`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T1 three_Lob_pi_div_three
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- The regular ideal tetrahedron's Lobachevsky value **is** the figure-8
per-tetrahedron Clausen value: `3·Λ(π/3) = Cl₂(π/3)`. -/
theorem three_Lob_pi_div_three :
    3 * (Cl_2 (2 * (Real.pi / 3)) / 2) = Cl_2 (Real.pi / 3) := by
  rw [Cl_2_two_pi_div_three]; ring

end BlochWignerLobachevsky
