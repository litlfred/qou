import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.LobPiDivTwo

/-!
# LayeredGluing: the octahedron and the coloured Jones polynomials

* `octahedron_volume_eq_jones`: the volume in `whitehead_volume` is the growth of the coloured Jones polynomials of the Whitehead link at the roots
  of unity `e^{2πi/N}`, by `whiteheadLink_volume_conjecture_of_braidLink`.

Archimedean step: T3 `octahedron_volume_eq_jones`

-- Ref: [thurston1978] The geometry and topology of three-manifolds, chapter 3.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open BlochWignerLobachevsky

/-- **The volume of the octahedron is the limit in `whiteheadLink_volume_conjecture_of_braidLink`**: `8 Λ(π/4) = 4 Cl₂(π/2)`, four times Catalan's
constant. -/
theorem octahedron_volume_eq_jones : 8 * Lob (Real.pi / 4) = ClausenFunctionMathlibFiller.Vol_Borromean / 2 := by
  rw [Lob, show 2 * (Real.pi / 4) = Real.pi / 2 by ring, ClausenFunctionMathlibFiller.Vol_Borromean]; ring

end QOU.Core.LayeredGluing
