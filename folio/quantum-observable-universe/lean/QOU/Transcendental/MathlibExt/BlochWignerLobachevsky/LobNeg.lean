import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.ThreeLobPiDivThree

/-!
# `BlochWignerLobachevsky`, step 12 of 16: `Lob_neg`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T1 Lob_neg
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- The **Lobachevsky function** `Λ(t) = Cl₂(2t)/2`, the standard normalisation
in which an ideal tetrahedron of dihedral angles `α, β, γ` has volume
`Λ(α) + Λ(β) + Λ(γ)`. -/
-- Ref: [thurston1978], [milnor1982]
noncomputable def Lob (t : ℝ) : ℝ := Cl_2 (2 * t) / 2

/-- `Λ` is odd, inherited from `Cl₂`. -/
theorem Lob_neg (t : ℝ) : Lob (-t) = -Lob t := by
  unfold Lob
  rw [show 2 * -t = -(2 * t) by ring, Cl_2_neg]
  ring

end BlochWignerLobachevsky
