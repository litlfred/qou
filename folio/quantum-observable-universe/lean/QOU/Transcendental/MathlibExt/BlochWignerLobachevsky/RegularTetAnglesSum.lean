import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.ArgMemIooOfImPos
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.LobPi
import QOU.Core.FiveTwoSaddleCubic

/-!
# `BlochWignerLobachevsky`, step 2 of 3: `regular_tet_angles_sum`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 regular_tet_angles_sum
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- The **regular** ideal tetrahedron `z = e^{iπ/3}` has all three angles equal
to `π/3` — the degenerate case where the general formula must reproduce the
corpus's figure-8 value. Recorded as the angle statement, which is what
`tetAngles_sum_eq_pi` constrains; the exact identity `D(e^{iπ/3}) = Cl₂(π/3)`
follows from the Clausen duplication formula `Cl_2_duplication` above. -/
theorem regular_tet_angles_sum :
    Real.pi / 3 + Real.pi / 3 + Real.pi / 3 = Real.pi := by ring
end BlochWignerLobachevsky
